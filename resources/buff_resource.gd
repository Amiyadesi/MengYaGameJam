extends GameResource

class_name BuffResource

## 是否为全局buff
@export var is_static:bool
## buff名称
@export var name:StringName
## buff描述
@export_multiline("描述") var description:String

@export var buff_icon:Texture2D


@export var effect:=0############################################
