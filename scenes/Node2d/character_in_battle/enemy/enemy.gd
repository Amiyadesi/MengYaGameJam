extends CharacterBattle

class_name EnemyBattle

@export var resource:EnemyBattleResource

@export var texture:Sprite2D

signal action
signal actionFinish

var id:int
#enemytexture直接给节点
var enemyName:String

var _player:CharacterBattle
var cardgamemanager:CardGameManager

func _ready() -> void:
	TurnFinish.connect(on_TurnFinish)
	add_to_group("CharacterBattle")

	
	
	_player = get_tree().get_first_node_in_group("PlayerBattle")
	cardgamemanager = get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	action.connect(on_action)
	await  get_tree().create_timer(randf_range(0,1)).timeout
	var tween =create_tween()
	tween.set_loops()
	tween.tween_property(self,"position:y",position.y-20,.5)
	tween.tween_property(self,"position:y",position.y+20,.5)
	

func _physics_process(_delta: float) -> void:
	print(health)
	if health == 0:
		cardgamemanager.EnemyGroup.erase(self)
		queue_free()


func init_enemy() -> void:
	id = resource.id
	enemyName = resource.enemyName
	texture.texture = resource.enemyTexture
	max_health = resource.max_health
	health = resource.health
	damage = resource.damage


func on_action() -> void :
	################################
	print(self,"攻击了")
	if _player == null:
		print(self,"未找到player，发生错误")
	else:
		attack(_player,damage)
		print("Player还剩",_player.health,"点血")

	await get_tree().create_timer(0.5).timeout
	actionFinish.emit()

	pass
