extends Control

class_name Card
var preDeck:CardDesk



func _physics_process(delta: float) -> void:
	state_machine(delta)


enum cardState{
	change,
	following,
	dragging,
	using,
	covering
	}



var velocity = Vector2.ZERO
var damping = 0.55 #阻尼，越小弹幅度越大,速度越小
var stiffness = 1200 #刚度

@export var cardCurrentState:cardState=cardState.following
var nextState:cardState
@export var follow_target:Node
var target_rotation: float = 0.0  # 目标旋转角度
var rotation_speed: float = 8.0  # 旋转速度

var oppo

func _ready() -> void:
	oppo = get_tree().get_first_node_in_group("opponent")

func state_machine(delta: float):
	match cardCurrentState:
		cardState.change:
			if nextState != cardState.covering:
				pass

			cardCurrentState = nextState
		
		
		
		cardState.following:
			if follow_target!=null:
				var target_position=follow_target.global_position
				var displacement = target_position - global_position
				var force = displacement * stiffness
				var rotation_offset = abs(target_rotation) * size.y * 0.5  # 0.3是调整系数，可根据需要修改
				target_position.y += rotation_offset
				velocity += force * delta
				velocity *= (1.0 - damping)
				global_position += velocity * delta
				# 平滑旋转到目标角度
				rotation = lerp_angle(rotation, target_rotation, rotation_speed * delta)
			
		

		cardState.dragging:
			var target_position = get_global_mouse_position() - size/2
			global_position = global_position.lerp(target_position, 0.6)
			# 拖拽时恢复竖直
			rotation = lerp_angle(rotation, 0.0, rotation_speed * delta)


			
		cardState.covering:
			$cardBack.show()
			$cardFace.hide()

		
		cardState.using:
			pass


func _on_button_button_down() -> void:
	if cardCurrentState != cardState.covering:
		nextState = cardState.dragging
		cardCurrentState = cardState.change
		if follow_target != null:
			follow_target.queue_free()


func _on_button_button_up() -> void:
	if cardCurrentState != cardState.covering:
		var mouse_position = get_global_mouse_position()
		var nodes = get_tree().get_nodes_in_group("usageZone")
		for node in nodes:
			if node.get_global_rect().has_point(mouse_position):
				nextState = cardState.using
				cardCurrentState = cardState.change
				return
	
		nextState = cardState.following
		cardCurrentState = cardState.change
		if preDeck == null:
			print(self,"无前置牌堆")
			return
		preDeck.add_card(self)

@export var cardResourse:CardResourse
@export var cardid:int
@export var cardName:String
@export var cardCost:int
@export var cardBottom:Texture2D
@export var cardImage:Texture2D
@export var cardAttributeTexture:Texture2D
@export var cardDescription:String


@export_enum("点","线","三角形","四边形","环") var attribute_type:String
@export_enum("消耗","攻击","技能") var type:String
@export_enum("普通","高级","稀有","传说") var quality:String



func initCard(append_resourse: CardResourse = null) -> void:
	add_to_group("card")
	
	
	var resourse: CardResourse
	if cardResourse != null:
		resourse = cardResourse
	elif append_resourse != null:
		resourse = append_resourse
	else:
		print("读取资源空")
		return
	
	cardid = resourse.id
	cardName = resourse.name
	cardCost = resourse.cost
	cardBottom = resourse.bottom
	cardImage = resourse.image
	cardDescription = resourse.description
	

	attribute_type = resourse.attribute_type
	type = resourse.type
	quality = resourse.quality


	cardCurrentState = cardState.following
	
	drawCard()

var pickButton :Button


func drawCard() -> void:
	pickButton = $Button
	
	$cardFace/cardBottom.texture = cardBottom
	$cardFace/cost.text = str(cardCost)
	$cardFace/name.text = cardName
	$cardFace/cardImage.texture = cardImage
	$cardFace/attributeTexture.texture = cardAttributeTexture
	$cardFace/description.text = cardDescription
	
