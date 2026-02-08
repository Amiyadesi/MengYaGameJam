extends CanvasLayer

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
	display_card.click.connect(on_card_click)
	display_card_2.click.connect(on_card_click)
	display_card_3.click.connect(on_card_click)
	

func set_resource() -> void:
	if state == "选buff":
		for i in display_array.size():
			display_array[i].display_resource = ResourceManager.get_rand_resource_by_type("buff")
	elif state == "选牌":
		for i in display_array.size():
			display_array[i].display_resource = ResourceManager.get_rand_resource_by_type("card")

		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_card_click(resource:GameResource) -> void:
	display_card.click.disconnect(on_card_click)
	display_card_2.click.disconnect(on_card_click)
	display_card_3.click.disconnect(on_card_click)
	animation_player.play_backwards("enter_3")
	await animation_player.animation_finished
	GameEvent.chosen_event.emit(resource,state)
