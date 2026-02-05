extends Control

class_name CardDesk

@onready var card_ware_house: Control = $cardWareHouse
@onready var card_poi_deck: HBoxContainer = $cardPoiDeck

# 扇形参数
@export var sector_angle: float = 50.0  # 扇形总角度（度）
@export var sector_radius: float = 800.0  # 扇形半径
@export var card_spacing: float = 120.0  # 卡牌之间的弧长间距
@export var base_height: float = -200.0  # 扇形中心点的Y偏移（负值表示在下方）
@export var center_offset: Vector2 = Vector2.ZERO  # 圆心坐标偏移


func _physics_process(_delta: float) -> void:
	if card_ware_house.get_child_count() != 0:
		var cards = card_ware_house.get_children()
		_update_card_fan_layout(cards)


func _update_card_fan_layout(cards: Array) -> void:
	var card_count = cards.size()
	if card_count == 0:
		return
	
	# 计算扇形中心点（在屏幕下方）
	var center_x = size.x / 2.0 + center_offset.x
	var center_y = size.y + abs(base_height) + center_offset.y
	
	# 计算总角度（基于卡牌数量和间距）
	var total_angle = min(deg_to_rad(sector_angle), deg_to_rad(card_spacing * (card_count - 1) / sector_radius * 180.0 / PI))
	
	for i in range(card_count):
		var card: Card = cards[i]
		if not card.follow_target:
			continue
		
		# 计算相对于中心的角度
		var center_index = (card_count - 1) / 2.0
		var offset_from_center = i - center_index
		var angle = 0.0
		
		if card_count == 1:
			angle = -PI / 2.0  # 单张卡牌朝上
		else:
			angle = -PI / 2.0 + (offset_from_center / center_index) * (total_angle / 2.0)
		
		# 计算扇形弧上的位置
		var x = center_x + sector_radius * cos(angle)
		var y = center_y + sector_radius * sin(angle)
		
		# 设置卡牌的目标旋转角度（相对于竖直方向）
		var rotation_angle = angle + PI / 2.0
		
		# 根据旋转角度添加垂直补偿，让视觉上保持同一高度
		# 旋转角度越大，向下补偿越多
		var rotation_compensation = abs(rotation_angle) * 150.0  # 150.0是调整系数
		if rotation_angle < 0:
			y += rotation_compensation
		else:
			y -= rotation_compensation/10
		
		# 更新follow_target的位置
		card.follow_target.global_position = Vector2(x, y)
		
		card.target_rotation = rotation_angle
		
		sort_node_by_position(cards)




func sort_node_by_position(childrens:Array):
	childrens.sort_custom(sort_by_position)
	for i in range(childrens.size()):
		if childrens[i].cardCurrentState:
			childrens[i].z_index = i
			card_ware_house.move_child(childrens[i],i)



func sort_by_position(a,b):
	return a.position.x < b.position.x

func add_card(cardToAdd:Card)->void:
	var global_poi = cardToAdd.global_position
	
	# 如果卡牌还没有follow_target，创建一个
	if not cardToAdd.follow_target:
		var cardBackground = Control.new()
		cardBackground.name = "FollowPoint"
		add_child(cardBackground)
		cardToAdd.follow_target = cardBackground
	
	if cardToAdd.get_parent():
		cardToAdd.get_parent().remove_child(cardToAdd)
	card_ware_house.add_child(cardToAdd)
	cardToAdd.global_position = global_poi
	
	cardToAdd.preDeck = self
	cardToAdd.cardCurrentState = cardToAdd.cardState.following



func card_count():
	return card_ware_house.get_child_count()
