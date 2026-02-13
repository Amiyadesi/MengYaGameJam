extends Control

@onready var return_button: ShaderButton = $ReturnButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return_button.pressed.connect(GuiTransitions.go_to.bind("Menu"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
