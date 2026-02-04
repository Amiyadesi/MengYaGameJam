extends Panel

@onready var return_button: Button = $ReturnButton
@onready var card_repos: Button = %CardRepos

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return_button.pressed.connect(hide)
	card_repos.pressed.connect(show)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
