extends CharacterBattle

class_name PlayerBattle

signal expenses_change(cur_expenses:int)
signal point_change(cur_point:int)
signal player_dead

@export var max_expenses: int = 3#费用
@onready var expenses: int = 0:
	set(v):
		v = max(0,v)
		if expenses == v:
			return
		expenses = v
		expenses_change.emit(v)


func _ready() -> void:
	TurnFinish.connect(on_TurnFinish)
	add_to_group("CharacterBattle")

	
	add_to_group("PlayerBattle")
	max_health = 100
	await  get_tree().create_timer(randf_range(0,1)).timeout
	var tween =create_tween()
	tween.set_loops()
	tween.tween_property(self,"position:y",position.y-20,1)
	tween.tween_property(self,"position:y",position.y+20,1)


func _physics_process(_delta: float) -> void:
	if health == 0:
		var tween = create_tween()
		tween.tween_property(self,"modulate:a",0,.5)
		tween.tween_callback(player_dead.emit)
		set_physics_process(false)

func on_health_be_set(v:int) -> void:
	super.on_health_be_set(v)
	point_change.emit(v)

func init_player() -> void:
	max_health = PlayerData.point
	health = PlayerData.point
	
	max_expenses = PlayerData.max_expenses
	expenses = PlayerData.expenses
	
	shield = PlayerData.shield
	if BuffData.BuffArray["ershiwugexiaoshi"]:
		expenses += 1
	if BuffData.BuffArray["jishiyu"]:
		expenses += 2
	if BuffData.BuffArray["shengmingdeqidian"]:
		expenses += 3
	if BuffData.BuffArray["shenmedounengzuodao"]:
		Strength += 1
	if BuffData.BuffArray["chumenzaiwai"]:
		shield += 5
	if BuffData.BuffArray["nibeibule"]:
		shield += 10
	
