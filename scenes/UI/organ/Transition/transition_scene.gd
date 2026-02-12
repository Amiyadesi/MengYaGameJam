class_name Transition
extends CanvasLayer

const Shader_Patterns:String = "res://scene/Transition/transition_pattern/"

signal transition_end(next_scene:Node)

@export var next_scene_path:String = ""
var latest_proccess:float = 0

@onready var animation_player: AnimationPlayer = %AnimationPlayer
@onready var texture_rect: TextureRect = %TextureRect
@onready var color_rect: ColorRect = %ColorRect
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer


var _png_cache := {}
var _png_count:int = 0
var is_show_prograss:bool 
var is_stage_transition:bool
var not_emit:bool = true



func rand_shader_fade(number: int = -1) -> void:
	animation_player.play("ShaderFade")
	await animation_player.animation_finished
	



func _ready() -> void:
	ResourceLoader.load_threaded_request(next_scene_path, "")
	rand_shader_fade()
	audio_stream_player.play()
	pass

func _process(delta: float) -> void:
	var process = []
	var loaded_status = ResourceLoader.load_threaded_get_status(next_scene_path, process)
	var new_process = process[0] * 100
	
	if new_process > latest_proccess:
		latest_proccess = new_process
	
	
	if loaded_status == ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED:
		var next_scene = ResourceLoader.load_threaded_get(next_scene_path)
		if animation_player.is_playing():
			await animation_player.animation_finished
			set_process(false)
			if is_stage_transition && not_emit:
				not_emit = false
				transition_end.emit(next_scene)
				animation_player.play_backwards("ShaderFade")
				await animation_player.animation_finished
				queue_free()
				return
			get_tree().change_scene_to_packed(next_scene)
