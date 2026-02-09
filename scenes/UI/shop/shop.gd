extends CanvasLayer

@onready var return_button: Button = $ReturnButton
@onready var card_parent: Control = $CardParent
@onready var buff_parent: Control = $BuffParent
@onready var coin_label: Label = $CoinLabel

var lable_array:Array[Label]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return_button.pressed.connect(exit)
	var index:int = 0
	for i in card_parent.get_children():
		if i is Label:
			lable_array.append(i)
		else:
			i.click.connect(on_card_click.bind(i))
			i.display_resource = ResourceManager.get_rand_card_resource_with_quality()
			lable_array[index].text += str(calculate(i.display_resource))
			index += 1
	var buff_array = ResourceManager.get_rand_resource_array_by_type("buff",2)
	index = 0
	for i in buff_parent.get_children():
		if i is DisplayCard:
			i.click.connect(on_card_click.bind(i))
			i.display_resource = buff_array[index]
			index += 1
			

func enter() -> void:
	var tween = create_tween()
	tween.set_parallel()
	tween.tween_property(card_parent,"modulate:a",1,.5).from(0)
	tween.tween_property(buff_parent,"modulate:a",1,.5).from(0)
	tween.tween_property(coin_label,"modulate:a",1,.5).from(0)
	tween.tween_property(return_button,"modulate:a",1,.5).from(0)


func on_card_click(resource: GameResource,card: DisplayCard) -> void:
	if verify_can_buy(resource):
		card.ban_input()
		if resource is CardResource:
			PlayerData.card_pile.append(resource.id)
		elif resource is BuffResource:
			PlayerData.buff_array.append(resource)
			BuffData.BuffArray.set(BuffData.BuffMap.get(resource.id),true)
			
	else:
		card.shake()
	pass

func get_resource(resource: GameResource) -> void:
	if resource is CardResource:
		PlayerData.card_pile.append(resource)

func verify_can_buy(resource:GameResource) -> bool:
	if resource is BuffResource:
		return true
	else:
		return calculate(resource)
		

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
	
	
