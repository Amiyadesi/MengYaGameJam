extends CharacterBattle

class_name EnemyBattle

@export var resource:EnemyBattleResource

@export var texture:Sprite2D


signal action
signal actionFinish

var id:int
#enemytexture直接给节点
var enemyName:String


func _ready() -> void:
	action.connect(on_action)
	await  get_tree().create_timer(randf_range(0,1)).timeout
	var tween =create_tween()
	tween.set_loops()
	tween.tween_property(self,"position:y",position.y-20,.5)
	tween.tween_property(self,"position:y",position.y+20,.5)
	

func init_enemy() -> void:
	id = resource.id
	enemyName = resource.enemyName
	texture.texture = resource.enemyTexture
	max_health = resource.max_health
	health = resource.health
	damage = resource.damage


func on_action() -> void :
	################################
	
	print(self,"行动")
	await get_tree().create_timer(5).timeout
	actionFinish.emit()

	pass
