extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SaveManager.setting_change.connect(func():
		var gradient_tex:GradientTexture2D = (material as ShaderMaterial).get_shader_parameter("gradient_tex")
		gradient_tex.gradient.colors[0] = SaveManager.current_setting.get("PlayerColor",Color.YELLOW)
		(material as ShaderMaterial).set_shader_parameter("gradient_tex", gradient_tex)
		)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
