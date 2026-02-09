extends CharacterBattle

class_name EnemyBattle

@export var resource:EnemyBattleResource

@export var texture:Sprite2D

signal action(turn:int)
@warning_ignore("unused_signal")
signal actionFinish#由行动脚本调用激发

var id:int
#enemytexture直接给节点
var enemyName:String

var _player:CharacterBattle
var cardgamemanager:CardGameManager

var action_script:EnemyAction
var loop_length:int

func _ready() -> void:
	TurnFinish.connect(on_TurnFinish)
	add_to_group("CharacterBattle")

	
	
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
		queue_free()


func init_enemy() -> void:
	id = resource.id
	enemyName = resource.enemyName
	texture.texture = resource.enemyTexture
	max_health = resource.max_health
	health = resource.health
	if BuffData.BuffArray["xianmu"]:
		max_health *= 2
		health *=2
	if BuffData.BuffArray["jidu"]:
		max_health *= 2
		health *= 2
	damage = resource.damage
	
	if resource.action_script != null:
		action_script = resource.action_script.new()
	
	loop_length = resource.loop_length



func action_manager(turn:int) -> void:
	var number = turn % loop_length + 1
	action_script.trigger(self,_player,number)
