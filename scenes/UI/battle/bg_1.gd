extends TextureRect

@export var is_in_menu:bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_color()
	SaveManager.setting_change.connect(set_color)


# Called every frame. 'delta' is the elapsed time since the previous frame.

func set_color() -> void:
	var gradient_tex:GradientTexture2D 
	if is_in_menu:
		gradient_tex = texture
	else:
		gradient_tex = (material as ShaderMaterial).get_shader_parameter("gradient_tex")
	gradient_tex.gradient.colors[0].r = SaveManager.current_setting.get("PlayerColor",Color.YELLOW).r
	gradient_tex.gradient.colors[0].g = SaveManager.current_setting.get("PlayerColor",Color.YELLOW).g
	gradient_tex.gradient.colors[0].b = SaveManager.current_setting.get("PlayerColor",Color.YELLOW).b
	if is_in_menu == false:
		(material as ShaderMaterial).set_shader_parameter("gradient_tex", gradient_tex)
