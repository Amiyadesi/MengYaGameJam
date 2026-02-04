extends CharacterBattle

class_name EnemyBattle

@export var resourse:EnemyBattleResourse

@export var texture:Sprite2D


signal action
signal actionFinish

var id:int
#enemytexture直接给节点
var enemyName:String


func _ready() -> void:
	action.connect(on_action)

func init_enemy() -> void:
	id = resourse.id
	enemyName = resourse.enemyName
	texture.texture = resourse.enemyTexture
	max_health = resourse.max_health
	health = resourse.health
	damage = resourse.damage


func on_action() -> void :
	################################
	print(self,"行动")
	await get_tree().create_timer(5).timeout
	actionFinish.emit()

	pass
