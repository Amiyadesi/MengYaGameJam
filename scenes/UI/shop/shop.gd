extends CanvasLayer

const BUFF_VALUE :int = 12

@onready var return_button: Button = $ReturnButton
@onready var card_parent: Control = $CardParent
@onready var buff_parent: Control = $BuffParent
@onready var coin_label: ScoreIndicator = $CoinLabel

var lable_array:Array[Label]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	coin_label.score_change(PlayerData.point)
	PlayerData.point_change.connect(on_point_changed)
	return_button.pressed.connect(exit)
	var index:int = 0
	for i in card_parent.get_children():
		if i is Label:
			lable_array.append(i)
		else:
			i.click.connect(on_card_click.bind(i))
			i.display_resource = ResourceManager.get_rand_card_resource_with_quality()
			lable_array[index].text += str(get_value(calculate(i.display_resource)))
			index += 1
	var buff_array = ResourceManager.get_rand_resource_array_by_type("buff",2)
	index = 0
	for i in buff_parent.get_children():
		if i is DisplayCard:
			i.click.connect(on_card_click.bind(i))
			i.display_resource = buff_array[index]
			index += 1
		else:
			i.text += str(get_value(BUFF_VALUE))
			

func enter() -> void:
	visible = true
	var tween = create_tween()
	tween.set_parallel()
	tween.tween_property(card_parent,"modulate:a",1,.5).from(0)
	tween.tween_property(buff_parent,"modulate:a",1,.5).from(0)
	tween.tween_property(coin_label,"modulate:a",1,.5).from(0)
	tween.tween_property(return_button,"modulate:a",1,.5).from(0)
	
func get_value(prime_value:int) -> int:
	if BuffData.BuffArray.get("pianyimeihaohuo",false):
		prime_value -= 1
	if BuffData.BuffArray.get("huobisanjia",false):
		prime_value -= 3
	return max(0,prime_value)

func on_point_changed(num: int) -> void:
	coin_label.score_change(num)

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
	var value:int
	if resource is BuffResource:
		value = get_value(BUFF_VALUE)
		
		if value < PlayerData.point:
			PlayerData.point -= value
			return true
		return false
	else:
		value = get_value(calculate(resource))
		if value < PlayerData.point:
			PlayerData.point -= value
			return true
		return false
		

func calculate(resource: CardResource) -> int:
	return 4 * (resource.quality+1) if resource.is_consume == false else 2 * (resource.quality+1) 

func exit() -> void:
	var tween = create_tween()
	tween.set_parallel()
	tween.tween_property(card_parent,"modulate:a",0,.5)
	tween.tween_property(buff_parent,"modulate:a",0,.5)
	tween.tween_property(coin_label,"modulate:a",0,.5)
	tween.tween_property(return_button,"modulate:a",0,.5)
	tween.chain().tween_callback(queue_free)
	
	
