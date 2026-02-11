extends Panel

const CardScene := preload("res://scenes/UI/card/cards/cards.tscn")

@export var card_pile:CardPile


@onready var return_button: Button = $ReturnButton
@onready var card_repos: Button = %CardRepos
@onready var card_container: GridContainer = $ScrollContainer/GridContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return_button.pressed.connect(hide)
	card_repos.pressed.connect(show)
	visibility_changed.connect(func():
		if visible:
			refresh())


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func refresh() -> void:
	for i in card_container.get_children():
		i.queue_free()
	for i in card_pile.pile:
		var card :Card = CardScene.instantiate()
		card_container.add_child(card)
		card.change_state(Card.cardState.covering)
		card.cardResource = ResourceManager.get_card_resource_by_id(i)
