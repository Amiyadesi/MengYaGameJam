extends PanelContainer

@export var chose_screen : ChoseScreen

@onready var static_buff_lable: RichTextLabel = $MarginContainer/HBoxContainer/VBoxContainer2/RichTextLabel
@onready var buff_button: Button = %BuffButton
@onready var return_button: Button = $MarginContainer/HBoxContainer/VBoxContainer/ReturnButton
@onready var margin_container: MarginContainer = $MarginContainer
@onready var rich_text_label: RichTextLabel = $MarginContainer/HBoxContainer/VBoxContainer2/RichTextLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	buff_button.pressed.connect(open)
	return_button.pressed.connect(close)
	chose_screen.chosen_event.connect(refresh.unbind(1))

func refresh() -> void:
	for i in PlayerData.buff_array:
		rich_text_label.append_text("[font_size=50]%s[/font_size]   %s\n" % [i.name,i.description])


func open() -> void:
	get_parent().visible = true
	var tween = create_tween()
	tween.tween_property(self,"position:y",0,.3).from(-180)

func close() -> void:
	var tween = create_tween()
	tween.tween_property(self,"position:y",-180,.3)
	tween.tween_callback(get_parent().hide)
