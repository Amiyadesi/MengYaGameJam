extends Control

const BGM_SHOP := preload("res://assets/music/shop.wav")
const TransitionScene := preload("res://scenes/UI/organ/Transition/TransitionScene.tscn")
const SettingScreen := preload("res://scenes/UI/setting_screen/setting_screen.tscn")

@export_range(0,1,0.01) var shop_appear_posibility:float = .2

@onready var chose_screen: CanvasLayer = $ChoseScreen
@onready var battle: CardGameManager = $Battle
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var shop: CanvasLayer = $Shop
@onready var preview_button: Button = %PreviewButton
@onready var preview_monster: CanvasLayer = $PreviewMonster
@onready var bgm_stream_player: AudioStreamPlayer = $BgmStreamPlayer
@onready var drop_card: CanvasLayer = $DropCard

var setting_screen: CanvasLayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_player.play("enter_3")
	preview_button.pressed.connect(func():
		animation_player.play_backwards("enter_3")
		await animation_player.animation_finished
		preview_monster.open()
		)
	await chose_screen.chosen_event
	animation_player.play("in_battle")
	battle.cardgameFinish.connect(on_card_game_finish)
	

func on_chosen_enemy_resource(resource:EnemyBattleResource) -> void:
	preview_monster.show_enemy(resource)

func on_card_game_finish() -> void:
	await get_tree().create_timer(.5).timeout
	animation_player.play_backwards("in_battle")
	await animation_player.animation_finished
	chose_screen.state = "选牌"
	chose_screen.set_resource()
	animation_player.play("enter_3")
	await chose_screen.chosen_event
	
	var appear_chance = shop_appear_posibility
	if BuffData.BuffArray.get("heyiwei", false):
		appear_chance = minf(1.0, appear_chance + 0.1)
	if randf_range(0,1) < appear_chance:
		shop.enter()
		bgm_stream_player.play()
		shop.visibility_changed.connect(get_tree().reload_current_scene)
		await shop.tree_exited
	if PlayerData.card_pile.size() > 30:
		drop_card.enter()
		await drop_card.tree_exited
	
	var transition: Transition = TransitionScene.instantiate()
	transition.next_scene_path = "res://scenes/UI/chess_board/chess_board.tscn"
	add_child(transition)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("esc"):
		if setting_screen == null:
			setting_screen = SettingScreen.instantiate()
			add_child(setting_screen)
		else:
			setting_screen.get_child(-1).exit()
	
