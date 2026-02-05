extends Area2D

class_name AimingArea

signal aiming(target:CharacterBattle)
signal unaiming(target:CharacterBattle)


func _ready() -> void:
#	add_to_group("AimingArea")
#	if owner is not CharacterBattle:
#		print("aiming_area位置绑定错误")
#	else:
#		print("绑定成功")
 
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exit)
	

func _on_mouse_entered() -> void:
	aiming.emit(owner)

func _on_mouse_exit() -> void:
	unaiming.emit(owner)
