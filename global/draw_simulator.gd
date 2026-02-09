extends Node

class_name draw_simulator

#卡的概率
#40,30,25,5
var card_quality = ["普通","高级","稀有","传说"]
var probability_card:Array[int] = [40,30,25,5]

func random_box(array:Array[int]) -> int:
	var box:Array[int] = []
	for count in array.size():
		for i in range(array[count]):
			box.append(count)
	
	box.shuffle()
	
	return box[0]

func _ready() -> void:
	print(card_quality[random_box(probability_card)])

func _physics_process(_delta: float) -> void:
	print(card_quality[random_box(probability_card)])
