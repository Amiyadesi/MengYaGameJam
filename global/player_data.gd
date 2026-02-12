extends Node

signal not_drag
signal point_change(num: int)

var card_pile:Array[int] 
var buff_array:Array[BuffResource]


@export var point:int = 10:
	set(v):
		point = v
		point_change.emit(v)
		if point == 0:
			get_tree().quit()




var shield: int = 0:
	set(v):
		v = max(0,v)
		shield = v


@export var max_expenses: int = 3#费用
@onready var expenses: int = max_expenses:
	set(v):
		v = clampi(v,0,max_expenses)
		if expenses == v:
			return
		expenses = v
		





var is_drag:bool

var battle_enter_count: int = 0:
	set(v):
		battle_enter_count = max(0, v)

func _ready() -> void:
	card_pile=[2,2,10,10,10,10,11,11,11,22,22,22,22,22,23,34,34,34,34,50,50]
	for i in range(30):
		card_pile.append(randi_range(1,ResourceManager.card_resources_array.size()))
