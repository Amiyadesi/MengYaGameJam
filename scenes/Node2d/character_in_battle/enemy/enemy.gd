extends CharacterBattle

class_name EnemyBattle

@export var resourse:EnemyBattleResourse

@export var texture:Sprite2D




var id:int
#enemytexture直接给节点
var enemyName:String
var health:int
var damage:int


func _ready() -> void:
	pass


func init_enemy() -> void:
	id = resourse.id
	enemyName = resourse.enemyName
#	texture.texture = resourse.enemyTexture
	health = resourse.health
	damage = resourse.damage
