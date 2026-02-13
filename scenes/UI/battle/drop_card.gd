extends CanvasLayer
class_name CardDrop

const MAX_COUNT :int= 36

@onready var display_card: DisplayCard = $ScrollContainer/GridContainer/DisplayCard
@onready var card_container: GridContainer = $ScrollContainer/GridContainer
@onready var left_lable: Label = $LeftLable


var current_count:int = 0
# Called when the node enters the scene tree for the first time.


func refresh() -> void:
	for i in PlayerData.card_pile:
		var card :DisplayCard = display_card.duplicate()
		card.show()
		card_container.add_child(card)
		card.click.connect(on_drop_card.bind(card))
		card.display_resource = ResourceManager.get_card_resource_by_id(i)
		current_count += 1
	left_lable.text = "还需弃牌数:" + str(current_count - MAX_COUNT)
	
	
func enter() -> void:
	visible = true
	var tween = create_tween()
	refresh()
	tween.tween_property(get_child(0),"modulate:a",1,.5).from(0).set_ease(Tween.EASE_IN_OUT)\
	.set_trans(Tween.TRANS_CUBIC)

func exit() -> void:
	var tween = create_tween()
	tween.tween_property(get_child(0),"modulate:a",0,.5).set_ease(Tween.EASE_IN_OUT)\
	.set_trans(Tween.TRANS_CUBIC)
	tween.tween_callback(queue_free)
	

func on_drop_card(resource: CardResource, card:DisplayCard) -> void:
	PlayerData.card_pile.erase(resource.id)
	card.ban_input()
	current_count -= 1
	left_lable.text = "还需弃牌数:" + str(current_count - MAX_COUNT)
	if current_count <= 30:
		for i in card_container.get_children():
			i.ban_input()
		exit()
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
