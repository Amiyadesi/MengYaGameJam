extends Control

class_name CardDesk

@onready var card_ware_house: Control = $cardWareHouse
@onready var card_poi_deck: HBoxContainer = $cardPoiDeck


func _physics_process(_delta: float) -> void:
	if card_ware_house.get_child_count() != 0:
		var cards = card_ware_house.get_children()
		sort_node_by_position(cards)
		# 为每个卡牌更新目标旋转角度和z_index
		var card_count = cards.size()
		for i in range(card_count):
			var card:Card = cards[i]
			if card.follow_target and card.cardCurrentState == card.cardState.following:
				# 计算相对于中心卡牌的索引偏移
				var center_index = (card_count - 1) / 2.0  # 使用浮点数来处理偶数情况
				var offset_from_center = i - center_index
				
				# 根据偏移计算旋转角度
				var max_angle = deg_to_rad(30.0)  # 最大旋转角度
				var angle_per_card = max_angle / max(center_index, 1)  # 每个偏移单位的角度
				card.target_rotation = offset_from_center * angle_per_card
				
				# 设置z_index：中间的卡牌最大，向两边递减
				var distance_from_center = abs(offset_from_center)
				card.z_index = card_count - int(distance_from_center * 2)
			elif card.cardCurrentState == card.cardState.dragging:
				# 拖动中的卡牌应该在最上层
				card.z_index = card_count + 100



func sort_node_by_position(children):
	children.sort_custom(sort_by_position)
	# 不再在这里修改z_index，由_physics_process处理



func sort_by_position(a,b):
	return a.position.x < b.position.x



func add_card(cardToAdd:Card)->void:
	var index = cardToAdd.z_index
	var cardBackground:Control=preload("res://scenes/UI/CARD/cardDesk/card_background.tscn").instantiate() #预加载附着点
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
