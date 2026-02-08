class_name StateContainer
extends HBoxContainer

@onready var label: Label = $TextureRect/Label

func _ready() -> void:
	hide()

func set_lable(num: int) -> void:
	if num > 0:
		label.text = str(num)
		show()
	else:
		hide()
