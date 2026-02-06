extends CharacterBody2D

class_name CharacterBattle

signal TurnFinish


@export var aimingArea:AimingArea



@export var max_health:int = 100
@onready var health: int = max_health:
	set(v):
		v = clampi(v,0,max_health)
		if health == v:
			return
		health = v


var damage:int = 0



var Strength:int = 0
#var Defense:int = 0
var Dot:int = 0#类似毒伤扣毒



func _ready() -> void:
	TurnFinish.connect(on_TurnFinish)
	add_to_group("CharacterBattle")


func attack(target:CharacterBattle,value:int):
	var new_value = value
	if Strength > 0:
		new_value = new_value + Strength

	target.under_attack(new_value)



func under_attack(value):
	var new_value = value
#	if Defense > 0:
#		new_value = maxi(1,new_value * 2 / 3)
	
	health -= new_value




func get_buff(buff_name:String,count:int):
	match buff_name:
		"Strength":
			Strength += count
		"Dot":
			Dot += count
	

func on_TurnFinish():#结算一轮
	Strength = 0
	
	
