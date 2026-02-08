extends GameResource

class_name CardResource


@export var id:int
@export var name:String
@export var cost:int
@export var image:Texture2D
@export var limit:int
@export var description:String

@export_enum("点","线","三角形","四边形","环") var attribute_type:int = 1
#@export_enum("消耗","攻击","技能") var type:String
@export_enum("普通","高级","稀有","传说") var quality:int = 1


@export var is_consume:bool = false

@export var effect_script:GDScript
