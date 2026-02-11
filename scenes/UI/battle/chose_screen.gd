extends CanvasLayer
class_name ChoseScreen

signal chosen_event(resource: GameResource)

@export_enum("弃牌","选牌","选buff") var state:String = "选buff"

@onready var display_card: DisplayCard = %DisplayCard
@onready var display_card_2: DisplayCard = %DisplayCard2
@onready var display_card_3: DisplayCard = %DisplayCard3
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

var display_array:Array[DisplayCard]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	display_array = [display_card,display_card_2,display_card_3]
	set_resource()
	
	

func set_resource() -> void:
	display_card.click.connect(on_card_click)
	display_card_2.click.connect(on_card_click)
	display_card_3.click.connect(on_card_click)
	if state == "选buff":
		var result_array = ResourceManager.get_rand_resource_array_by_type("buff",3)
		for i in display_array.size():
			display_array[i].display_resource = result_array[i]
	elif state == "选牌":
		var result_array = ResourceManager.get_rand_resource_array_by_type("card",3)
		for i in display_array.size():
			display_array[i].display_resource = result_array[i]




func on_card_click(resource:GameResource) -> void:
	display_card.click.disconnect(on_card_click)
	display_card_2.click.disconnect(on_card_click)
	display_card_3.click.disconnect(on_card_click)
	if state == "选buff":
		animation_player.play_backwards("enter_3")
		await animation_player.animation_finished
		PlayerData.buff_array.append(resource)
		BuffData.BuffArray.set(BuffData.BuffMap.get(resource.id),true)
		print(BuffData.BuffArray.get(BuffData.BuffMap.get(resource.id)))
		chosen_event.emit(resource)
	elif state == "选牌":
		animation_player.play_backwards("enter_3")
		await animation_player.animation_finished
		PlayerData.card_pile.append(resource.id)
		chosen_event.emit(resource)
