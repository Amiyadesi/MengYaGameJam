extends CharacterBattle

class_name EnemyBattle

@export var resource:EnemyBattleResource

static var IntentTex :Dictionary[String,Texture2D] = {
	"heal": preload("res://assets/textures/state_show/heal.png"),
	"triangle_dot": preload("res://assets/textures/state_show/triangle_dot.png"),
	"rectangle_dot": preload("res://assets/textures/state_show/rectangle_dot.png"),
	"attack": preload("res://assets/textures/state_show/powaer.png"),
	"weak": preload("res://assets/textures/state_show/weak.png"),
	"defend": preload("res://assets/textures/state_show/defend.png"),
	"bleeding": preload("res://assets/textures/state_show/bleeding.png"),
	"aimming": preload("res://assets/textures/state_show/target.png"),
}


signal action(turn:int)
@warning_ignore("unused_signal")
signal actionFinish#由行动脚本调用激发

var id:int
#enemytexture直接给节点
var enemyName:String
var initial_intent:Array[String]

var _player:CharacterBattle
var cardgamemanager:CardGameManager

var action_script:EnemyAction
var loop_length:int

@onready var intent_tex_container: HBoxContainer = $IntentTexContainer
@onready var intent_tex_temple: TextureRect = $IntentTexContainer/IntentTexTemple
@onready var health_progress_bar: ProgressBar = $HealthProgressBar

func refresh_intent(...keys:Array) -> void:
	for i in intent_tex_container.get_child_count()-1:
		intent_tex_container.get_child(i+1).queue_free()
	for i in keys:
		
		if i is String:
			var intent_tex = intent_tex_temple.duplicate()
			intent_tex.texture = IntentTex.get(i,null)
			intent_tex_container.add_child(intent_tex)
			intent_tex.show()
		else:
			for j in i:
				var intent_tex = intent_tex_temple.duplicate()
				intent_tex.texture = IntentTex.get(j,null)
				intent_tex_container.add_child(intent_tex)
				intent_tex.show()

func _ready() -> void:
	super._ready()
	add_to_group("CharacterBattle")
	intent_tex_temple.hide()

	
	
	_player = get_tree().get_first_node_in_group("PlayerBattle")
	cardgamemanager = get_tree().get_first_node_in_group("CardGameManager") as CardGameManager

	action.connect(action_manager)
	await  get_tree().create_timer(randf_range(0,1)).timeout
	var tween =create_tween()
	tween.set_loops()
	tween.tween_property(self,"position:y",position.y-20,.5)
	tween.tween_property(self,"position:y",position.y+20,.5)



func _physics_process(_delta: float) -> void:
	if health == 0:
		cardgamemanager.EnemyGroup.erase(self)
		var tween = create_tween()
		tween.tween_property(self,"modulate:a",0,.5)
		tween.tween_callback(hide)
		set_physics_process(false)


func init_enemy() -> void:
	id = resource.id
	enemyName = resource.enemyName
	sprite.texture = resource.enemyTexture
	max_health = resource.max_health
	health = resource.health
	shield = resource.defend
	damage = resource.damage
	if BuffData.BuffArray["xianmu"]:
		max_health *= 2
		health *=2
	if BuffData.BuffArray["jidu"]:
		max_health *= 2
		health *= 2
	if BuffData.BuffArray["moshujiqiao"]:
		get_dot_triangle(1)
	if BuffData.BuffArray["rangwokankan"]:
		get_dot_quadrilateral(1)
	if BuffData.BuffArray["woxihuanni"]:
		extra_quadrilater_percentage += 0.1
	if resource.action_script != null:
		action_script = resource.action_script.new()
	
	loop_length = resource.loop_length
	initial_intent = resource.initial_intent
	if initial_intent != []:
		refresh_intent(initial_intent)

func on_health_be_set(v:int) -> void:
	super.on_health_be_set(v)
	health_progress_bar.value = float(v)/float(max_health)

func action_manager(turn:int) -> void:
	var number = turn
	action_script.trigger(self,_player,number)
