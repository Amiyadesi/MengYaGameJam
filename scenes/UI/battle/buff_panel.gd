extends PanelContainer


@onready var static_buff_lable: RichTextLabel = $MarginContainer/HBoxContainer/VBoxContainer2/RichTextLabel
@onready var buff_button: Button = %BuffButton
@onready var return_button: Button = $MarginContainer/HBoxContainer/VBoxContainer/ReturnButton
@onready var margin_container: MarginContainer = $MarginContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	buff_button.pressed.connect(open)
	return_button.pressed.connect(close)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func open() -> void:
	get_parent().visible = true
	var tween = create_tween()
	tween.tween_property(self,"position:y",0,.3).from(-180)

func close() -> void:
	var tween = create_tween()
	tween.tween_property(self,"position:y",-180,.3)
	tween.tween_callback(get_parent().hide)
