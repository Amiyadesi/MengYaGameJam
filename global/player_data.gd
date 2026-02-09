extends Node

signal not_drag

@export var card_pile:Array[int] 

@export var max_health:int = 100
@onready var health: int = max_health:
	set(v):
		v = clampi(v,0,max_health)
		if health == v:
			return
		health = v


var shield: int = 0:
	set(v):
		v = max(0,v)
		shield = v


@export var max_expenses: int = 3#费用
@onready var expenses: int = 0:
	set(v):
		v = clampi(v,0,max_expenses)
		if expenses == v:
			return
		expenses = v





@export var max_health:int = 100
@onready var health: int = max_health:
	set(v):
		v = clampi(v,0,max_health)
		if health == v:
			return
		health = v


var shield: int = 0:
	set(v):
		v = max(0,v)
		shield = v



@export var max_expenses: int = 3#费用
@onready var expenses: int = 0:
	set(v):
		v = clampi(v,0,max_expenses)
		if expenses == v:
			return
		expenses = v





var is_drag:bool

func _ready() -> void:
	for i in range(10):
		card_pile.append(0)
