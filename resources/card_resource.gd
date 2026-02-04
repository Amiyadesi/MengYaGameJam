<<<<<<< HEAD
class_name CradResource
extends Node
=======
extends Resource
>>>>>>> 005fdc24487f37e51de64549a99c64d7efbf28e4

class_name CardResourse


@export var id:int
@export var name:String
@export var cost:int
@export var bottom:Texture2D
@export var image:Texture2D
@export var attribute_texture:Texture2D
@export var description:String

@export_enum("点","线","三角形","四边形","环") var attribute_type:String
@export_enum("消耗","攻击","技能") var type:String
@export_enum("普通","高级","稀有","传说") var quality:String
