extends Control

class_name Card
var preDeck:CardDesk

const CardDissolve := preload("res://resources/shader/card_dissolve.tres")


@onready var light: ColorRect = $cardFace/ColorRect
@onready var card_bottom: TextureRect = $cardFace/cardBottom
@onready var cost: Label = $cardFace/cost
@onready var name_lable: Label = $cardFace/name
@onready var card_image: TextureRect = $cardFace/cardImage
@onready var attribute_texture: TextureRect = $cardFace/attributeTexture
@onready var description: RichTextLabel = $cardFace/description


func _physics_process(delta: float) -> void:
	state_machine(delta)



enum cardState{
	change,
	following,
	dragging,
	aiming,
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

var oppo:CharacterBattle
var _player:PlayerBattle
@onready var button: Button = $Button


func _ready() -> void:
	
	oppo = get_tree().get_first_node_in_group("opponent")
	mouse_entered.connect(func(): is_mouse_enter = true)
	mouse_exited.connect(func(): is_mouse_enter = false)
	
	card_bottom.material = CardDissolve.duplicate_deep()
	cost.material = CardDissolve.duplicate_deep()
	name_lable.material = CardDissolve.duplicate_deep()
	card_image.material = CardDissolve.duplicate_deep()
	attribute_texture.material = CardDissolve.duplicate_deep()
	description.material = CardDissolve.duplicate_deep()
	
	
	_player = get_tree().get_first_node_in_group("PlayerBattle")


@export var grabbing_position:Vector2

func state_machine(delta: float):
	match cardCurrentState:
		cardState.change:
			if nextState == cardState.using:
				if _player == null:
					print("卡牌",self,"未识别到玩家,发生错误")
				else:
					PlayerData.is_drag = false
					cardEffect.trigger(_player,oppo)
			elif nextState == cardState.dragging || nextState == cardState.aiming:
				PlayerData.is_drag = true
			else:
				PlayerData.is_drag = false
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
			if (target_position + size/2).y < grabbing_position.y:
				global_position = global_position.lerp(grabbing_position - size/2,0.6)
			else:
				global_position = global_position.lerp(target_position, 0.6)
				# 拖拽时恢复竖直
			rotation = lerp_angle(rotation, 0.0, rotation_speed * delta)


		cardState.aiming:
			var target_position = get_global_mouse_position() - size/2
			if (target_position + size/2).y < grabbing_position.y:
				global_position = global_position.lerp(grabbing_position - size/2,0.6)
			else:
				global_position = global_position.lerp(target_position, 0.6)
				# 拖拽时恢复竖直
			rotation = lerp_angle(rotation, 0.0, rotation_speed * delta)
			
			
			
		cardState.covering:
			pass
		
		cardState.using:
			set_physics_process(false)
			if cardResource.is_consume:
				PlayerData.card_pile.erase(cardResource.id)
			light.modulate.a -= 0.04
			var tween = create_tween()
			tween.set_parallel()
			tween.tween_property(card_bottom.material,"shader_parameter/progress",1.2,.5).from(-1.0)
			tween.tween_property(cost.material,"shader_parameter/progress",1.2,.5).from(-1.0)
			tween.tween_property(name_lable.material,"shader_parameter/progress",1.2,.5).from(-1.0)
			tween.tween_property(card_image.material,"shader_parameter/progress",1.2,.5).from(-1.0)
			tween.tween_property(attribute_texture.material,"shader_parameter/progress",1.2,.5).from(-1.0)
			tween.tween_property(description.material,"shader_parameter/progress",1.2,.5).from(-1.0)
			tween.chain().tween_callback(queue_free)
			
			pass


func change_state(_next_state:cardState):
	nextState = _next_state
	cardCurrentState = cardState.change


func _on_button_button_down() -> void:
	if cardCurrentState != cardState.covering and cardCurrentState != cardState.aiming:
		change_state(cardState.dragging)



func _on_button_button_up() -> void:
	if cardCurrentState == cardState.aiming:
		if cardCost <= _player.expenses:
			_player.expenses -= cardCost
			print("player剩余费用:",_player.expenses)
			PlayerData.not_drag.emit()
			change_state(cardState.using)


		else:
			print("费用不够")
			PlayerData.not_drag.emit()
			shake()
			change_state(cardState.following)
			
		return
		
	if cardCurrentState != cardState.covering :
		change_state(cardState.following)
		if preDeck == null:
			print(self,"无前置牌堆")
			return

@export var cardResource:CardResource: set = draw_card

@export var cardid:int

@export var cardName:String:
	set(v):
		if v == "": return
		cardName = v
		name_lable.text = cardName

@export var cardCost:int:
	set(v):
		if v < 0: return
		cardCost = v
		cost.text = str(cardCost)



@export var cardImage:Texture2D:
	set(v):
		if v == null: return
		cardImage = v
		card_image.texture = cardImage



@export var cardDescription:String:
	set(v):
		if v == "": return
		cardDescription = v
		description.text = cardDescription

@export var cardIsConsume:bool:###########################
	set(v):
		cardIsConsume = v


@export var cardEffect:CardEffect:
	set(v):
		if v == null: return
		cardEffect = v



@export_enum("点","线","三角形","四边形","环") var attribute_type:int
#@export_enum("消耗","攻击","技能") var type:String
@export_enum("普通","高级","稀有","传说") var quality:int




func changeCard(append_resource: CardResource = null) -> void:
	add_to_group("card")
	if append_resource != null:
		cardResource = append_resource

	else:
		print("读取资源空")
		return


	cardCurrentState = cardState.following
	
func change_visual_by_quality() -> void:
	match quality:
		0:
			light.color = Color(0.282, 0.282, 0.282, 1.0)
			card_bottom.texture = preload("res://assets/textures/card_bottom_picture/0.png")
			
		1:
			light.color = Color(0.367, 0.509, 0.834, 1.0)
			card_bottom.texture = preload("res://assets/textures/card_bottom_picture/1.png")
			
		2:
			light.color = Color(0.676, 0.263, 0.675, 1.0)
			card_bottom.texture = preload("res://assets/textures/card_bottom_picture/2.png")
			
		3:
			light.color = Color(0.855, 0.796, 0.059, 1.0)
			card_bottom.texture = preload("res://assets/textures/card_bottom_picture/3.png")
			

func change_visual_by_attribute_type() -> void:
	match attribute_type:
		0:
			attribute_texture.texture = preload("res://assets/textures/card_elements/dot.png")
			
		1:
			attribute_texture.texture = preload("res://assets/textures/card_elements/line.png")
			
		2:
			attribute_texture.texture = preload("res://assets/textures/card_elements/triangle.png")
			
		3:
			attribute_texture.texture = preload("res://assets/textures/card_elements/quadrilateral.png")
			
		4:
			attribute_texture.texture = preload("res://assets/textures/card_elements/ring.png")
			
			
func draw_card(resource: CardResource = null) -> void:
	if resource == null: return
	cardResource = resource
	
	cardid = resource.id
	cardName = resource.name
	cardCost = resource.cost
	cardImage = resource.image
	cardDescription = resource.description
	cardIsConsume = resource.is_consume
	if resource.is_consume:
		modulate.a = .5

	attribute_type = resource.attribute_type
	quality = resource.quality
	change_visual_by_quality()
	change_visual_by_attribute_type()
	
	if resource.effect_script != null:
		cardEffect = resource.effect_script.new()
	
	connect_aiming_signal()


func connect_aiming_signal():
	var potential_targets = get_tree().get_nodes_in_group("CharacterBattle")
	for target in potential_targets:
		if target is CharacterBattle:
			target.aimingArea.aiming.connect(check_aiming)
			target.aimingArea.unaiming.connect(check_unaiming)


func check_aiming(target:CharacterBattle):
	if cardCurrentState == cardState.dragging:
		oppo = target
		change_state(cardState.aiming)


func check_unaiming(target:CharacterBattle):
	if oppo == target:
		oppo = null
	if cardCurrentState == cardState.aiming:
		change_state(cardState.dragging)

func shake( strength: float = 30, duration: float = 0.4) -> void:

	var orig_pos := position
	var shake_count := 10
	var tween := create_tween()
	
	for i in shake_count:
		var shake_offset := Vector2(randf_range(-10, 10), randf_range(-10, 10))
		var target := orig_pos + strength * shake_offset
		if i % 2 == 0: 
			target = orig_pos
		tween.tween_property(self, "position", target, duration / float(shake_count))
		strength *= 0.75
	
	tween.finished.connect(
	func(): 
		if self:
			self.position = orig_pos)
			
