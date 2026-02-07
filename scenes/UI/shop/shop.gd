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
	for i in card_parent.get_children():
		if i is Label:
			lable_array.append(i)
		else:
			card_array.append(i)
			i.click.connect(on_card_click.bind(i))
			
	for i in buff_parent.get_children():
		if i is DisplayCard:
			card_array.append(i)
			i.click.connect(on_card_click.bind(i))




func on_card_click(resource: GameResource,card: DisplayCard) -> void:
	if verify_can_buy(resource):
		card.ban_input()
	else:
		pass
	pass

func verify_can_buy(resource:GameResource) -> bool:
	if resource is BuffResource:
		return true
	else:
		return calculate(resource)
	return true

func calculate(resource: CardResource) -> int:
	return pow(3,resource.quality+1)

func exit() -> void:
	var tween = create_tween()
	tween.set_parallel()
	tween.tween_property(card_parent,"modulate:a",0,.5)
	tween.tween_property(buff_parent,"modulate:a",0,.5)
	tween.tween_property(coin_label,"modulate:a",0,.5)
	tween.tween_property(return_button,"modulate:a",0,.5)
	tween.chain().tween_callback(queue_free)
	
	
