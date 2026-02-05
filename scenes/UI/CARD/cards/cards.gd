extends Control

class_name Card
var preDeck:CardDesk

@onready var light: ColorRect = $cardFace/ColorRect
@onready var card_bottom: TextureRect = $cardFace/cardBottom
@onready var cost: Label = $cardFace/cost
@onready var name_lable: Label = $cardFace/name
@onready var card_image: TextureRect = $cardFace/cardImage
@onready var attribute_texture: TextureRect = $cardFace/attributeTexture
@onready var description: Label = $cardFace/description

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
@export var follow_target:CanvasItem
var target_rotation: float = 0.0  # 目标旋转角度
var rotation_speed: float = 8.0  # 旋转速度
var is_mouse_enter:bool

var oppo

func _ready() -> void:
	oppo = get_tree().get_first_node_in_group("opponent")
	mouse_entered.connect(func(): is_mouse_enter = true)
	mouse_exited.connect(func(): is_mouse_enter = false)
	
	

func state_machine(delta: float):
	match cardCurrentState:
		cardState.change:
			if nextState != cardState.covering:
				pass

			cardCurrentState = nextState
		
		
		
		cardState.following:
			if follow_target!=null:
				var target_position = follow_target.global_position
				# 让卡牌的中心跟随目标点
				var displacement = target_position - (global_position + size / 2.0)
				var force = displacement * stiffness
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

@export var cardResourse:CardResource: set = draw_card
@export var cardid:int
@export var cardName:String:
	set(v):
		if v == "": return
		cardName = v
		name_lable.text = cardName
@export var cardCost:int:
	set(v):
		if v == 0: return
		cardCost = v
		cost.text = str(cardCost)
@export var cardBottom:Texture2D:
	set(v):
		if v == null: return
		cardBottom = v
		card_bottom.texture = cardBottom
@export var cardImage:Texture2D:
	set(v):
		if v == null: return
		cardImage = v
		card_image.texture = cardImage
@export var cardAttributeTexture:Texture2D:
	set(v):
		if v == null: return
		cardAttributeTexture = v
		cardAttributeTexture.texture = cardAttributeTexture
@export var cardDescription:String:
	set(v):
		if v == "": return
		cardDescription = v
		description.text = cardDescription


@export_enum("点","线","三角形","四边形","环") var attribute_type:String
@export_enum("消耗","攻击","技能") var type:String
@export_enum("普通","高级","稀有","传说") var quality:String




func changeCard(append_resourse: CardResource = null) -> void:
	add_to_group("card")
	if append_resourse != null:
		cardResourse = append_resourse
	else:
		print("读取资源空")
		return


	cardCurrentState = cardState.following
	

func draw_card(resource: CardResource = null) -> void:
	if resource == null: return
	
	cardid = resource.id
	cardName = resource.name
	cardCost = resource.cost
	cardBottom = resource.bottom
	cardImage = resource.image
	cardDescription = resource.description
	

	attribute_type = resource.attribute_type
	type = resource.type
	quality = resource.quality



func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == 1:
			if Rect2(global_position,size*scale).has_point(event.global_position):
				if event.pressed:
					_on_button_button_down()
					get_viewport().set_input_as_handled()
				else:
					_on_button_button_up()
					get_viewport().set_input_as_handled()
					
