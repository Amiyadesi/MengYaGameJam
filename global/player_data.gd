extends Node

signal not_drag
signal point_change(num: int)

var card_pile:Array[int] 
var buff_array:Array[BuffResource]


@export var point:int = 100:
	set(v):
		point = v
		point_change.emit(v)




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

func _ready() -> void:
	for i in range(30):
		card_pile.append(randi_range(1,ResourceManager.card_resources_array.size()))
