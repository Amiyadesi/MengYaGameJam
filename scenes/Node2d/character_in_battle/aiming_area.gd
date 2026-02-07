extends Area2D

class_name AimingArea

signal aiming(target:CharacterBattle)
signal unaiming(target:CharacterBattle)
@export var animate_lable:Label


func _ready() -> void:
#	add_to_group("AimingArea")
#	if owner is not CharacterBattle:
#		print("aiming_area位置绑定错误")
#	else:
#		print("绑定成功")
	animate_lable.hide()
	PlayerData.not_drag.connect(func():
		if animate_lable != null:
			animate_lable.visible = false
		)
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exit)
	

func _on_mouse_entered() -> void:
	if PlayerData.is_drag:
		aiming.emit(owner)
		if animate_lable != null:
			animate_lable.visible = true

func _on_mouse_exit() -> void:
	unaiming.emit(owner)
	if animate_lable != null:
		animate_lable.visible = false
