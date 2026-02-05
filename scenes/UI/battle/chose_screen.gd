extends CanvasLayer

@export_enum("弃牌","选牌") var state:String = "选牌"

@onready var display_card: DisplayCard = %DisplayCard
@onready var display_card_2: DisplayCard = %DisplayCard2
@onready var display_card_3: DisplayCard = %DisplayCard3
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"

var display_array:Array[DisplayCard]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	display_array = [display_card,display_card_2,display_card_3]
	display_card.click.connect(on_card_click)
	display_card_2.click.connect(on_card_click)
	display_card_3.click.connect(on_card_click)
	

func set_resource(resource_array:Array[GameResource] = []) -> void:
	for i in resource_array.size():
		display_array[i].display_resource = resource_array[i]


		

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
