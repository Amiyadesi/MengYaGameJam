extends CanvasLayer

@export_enum("弃牌","选牌","选Buff") var state:String = "选Buff"

@onready var display_card: Control = %DisplayCard
@onready var display_card_2: Control = %DisplayCard2
@onready var display_card_3: Control = %DisplayCard3


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	display_card.click.connect(on_card_click)
	display_card_2.click.connect(on_card_click)
	display_card_3.click.connect(on_card_click)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func on_card_click(resource:GameResource) -> void:
	GameEvent.chosen_event.emit(resource,state)
