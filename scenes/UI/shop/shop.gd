extends CanvasLayer

@onready var return_button: Button = $ReturnButton
@onready var card_parent: Control = $CardParent
@onready var buff_parent: Control = $BuffParent
@onready var coin_label: Label = $CoinLabel

var lable_array:Array[Label]
var card_array:Array[DisplayCard]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return_button.pressed.connect(exit)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func exit() -> void:
	var tween = create_tween()
	tween.set_parallel()
	tween.tween_property(card_parent,"modulate:a",0,.5)
	tween.tween_property(buff_parent,"modulate:a",0,.5)
	tween.tween_property(coin_label,"modulate:a",0,.5)
	tween.tween_property(return_button,"modulate:a",0,.5)
	tween.chain().tween_callback(queue_free)
	
	
