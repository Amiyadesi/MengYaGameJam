extends Resource

class_name EnemyBattleResource

@export var id:int
@export var enemyName:String
@export var enemyTexture:Texture2D
@export var defend:int
@export var max_health:int
@export var health:int
@export var damage:int
@export_multiline() var skill_description:String
@export var initial_intent:Array[String]

@export var action_script:GDScript

@export var loop_length:int = 1 
