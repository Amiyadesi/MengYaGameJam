extends Node


#卡的概率
#40,30,25,5
var card_quality = ["普通","高级","稀有","传说"]

var probability_card:Array[int] = [40,30,25,5]

func random_box(array:Array[int]) -> int:
	var box:Array[int] = []
	for count in array.size():
		for i in range(array[count]):
			box.append(count)
	
	
	return box.pick_random()



func _ready() -> void:
	pass
#	got_random_cards_with_message(20)

func _physics_process(_delta: float) -> void:
	#print(card_quality[random_box(probability_card)])
	pass


const card_id_count:int = 59

func got_random_cards_with_message(count:int):############用来获取卡牌,获取信息主要用于测试测试
	var card_ids = got_cards_id_by_random_box(count)
	print("抽取id为",card_ids)
	
	for i in card_ids:
		var card_resource = load("res://resources/card_resourse/" + str(i) + ".tres") as CardResource
		var card_name = card_resource.name
		print("最后获得:",card_name)


func got_cards_id_by_random_box(count:int) -> Array[int]:#######用来获取一定数量卡牌id，因为不重，个数太多会while死循环
	var ids_return : Array[int] = []
	for i in range(count):
		var random_quality = random_box(probability_card)

		print("随机稀有度为：",card_quality[random_quality])
	
		var cards_id:Array[int] = choose_cards_id_by_quality(random_quality)
		#print("符合条件的id有:",cards_id)
		var new_id = cards_id.pick_random()
		while new_id in ids_return:
			new_id = cards_id.pick_random()
		ids_return.append(new_id)
	return ids_return


func choose_cards_id_by_quality(quality:int) -> Array[int]:
	var card_id_box:Array[int] = []
	var base_path: String = "res://resources/card_resourse/"
	
	for i in range(card_id_count):
		var resource_path: String = base_path + str( i + 1 ) + ".tres"
		var target_resource = load(resource_path)
		if target_resource == null :
			print("空的路径:",resource_path)
			continue

		if not "quality" in target_resource:
			print("路径",resource_path,"无稀有度选项")
			continue

		if target_resource.quality == quality:
			card_id_box.append( i + 1 )


	return card_id_box
