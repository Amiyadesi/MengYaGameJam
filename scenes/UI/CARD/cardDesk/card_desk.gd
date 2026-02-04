extends Control

class_name CardDesk

@onready var card_ware_house: Control = $cardWareHouse
@onready var card_poi_deck: HBoxContainer = $cardPoiDeck


func _physics_process(_delta: float) -> void:
	if card_ware_house.get_child_count() != 0:
		var cards = card_ware_house.get_children()
		sort_node_by_position(cards)



func sort_node_by_position(children):
	children.sort_custom(sort_by_position)
	for i in range(children.size()):
		if children[i].cardCurrentState:
			children[i].z_index = i
			card_ware_house.move_child(children[i],i)



func sort_by_position(a,b):
	return a.position.x < b.position.x



func add_card(cardToAdd)->void:
	var index = cardToAdd.z_index
	var cardBackground=preload("res://scenes/UI/CARD/cardDesk/card_background.tscn").instantiate() #预加载附着点
	card_poi_deck.add_child(cardBackground)
	
	if index <= card_poi_deck.get_child_count(): #用于将卡牌插入组
		card_poi_deck.move_child(cardBackground,index)
	else :
		card_poi_deck.move_child(cardBackground,-1)
	
	var global_poi = cardToAdd.global_position
	
	if cardToAdd.get_parent():
		cardToAdd.get_parent().remove_child(cardToAdd)
	card_ware_house.add_child(cardToAdd) #将牌加入牌桌
	cardToAdd.global_position=global_poi #加入牌桌后位置会有所偏移，用于修正
	
	cardToAdd.follow_target=cardBackground #让卡牌跟随生成附着点
	
	cardToAdd.preDeck = self
	
	cardToAdd.cardCurrentState = cardToAdd.cardState.following



func card_count():
	return card_ware_house.get_child_count()
