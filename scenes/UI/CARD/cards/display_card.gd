class_name DisplayCard
extends Control

signal click(resource:GameResource)



@export var display_resource: GameResource: set = load_resource

@onready var light: ColorRect = $cardFace/ColorRect
@onready var card_bottom: TextureRect = %cardBottom
@onready var cost: Label = %cost
@onready var name_lable: Label = %name
@onready var attribute_texture: TextureRect = %attributeTexture
@onready var card_image: TextureRect = %cardImage
@onready var description: RichTextLabel = %description

var hover_tween: Tween
var is_mouse_entered: bool
var can_input:bool = true
var original_scale: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	original_scale = scale
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	load_resource(display_resource)
	
func ban_input() -> void:
	can_input = false
	if mouse_entered.is_connected(_on_mouse_entered) && mouse_exited.is_connected(_on_mouse_exited):
		mouse_entered.disconnect(_on_mouse_entered)
		mouse_exited.disconnect(_on_mouse_exited)
	var tween = create_tween()
	tween.tween_property(self,"modulate:a",.5,.3)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton && is_mouse_entered && event.button_index == 1 && event.pressed && can_input:
		print(display_resource)
		click.emit(display_resource)
		



func _on_mouse_entered() -> void:
	if hover_tween:
		hover_tween.kill()
	is_mouse_entered = true
	hover_tween = create_tween()
	hover_tween.tween_property(self, "scale", original_scale * 1.1, 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)


func _on_mouse_exited() -> void:
	if hover_tween:
		hover_tween.kill()
	is_mouse_entered = false
	hover_tween = create_tween()
	hover_tween.tween_property(self, "scale", original_scale, 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)


# 加载资源
func load_resource(resource: GameResource = null) -> void:
	if resource == null:
		return
	display_resource = resource
	# 判断资源类型
	if resource is CardResource:
		load_card_resource(resource)
	elif resource is BuffResource:
		load_buff_resource(resource)


# 加载卡牌资源
func load_card_resource(resource: CardResource) -> void:
	if cost:
		cost.text = str(resource.cost)
		cost.visible = true
	if name_lable:
		name_lable.text = resource.name
	if card_image:
		card_image.texture = resource.image
		card_image.show()
	if description:
		description.text = resource.description
	if light:
		change_visual_by_quality(resource.quality)
		card_bottom.scale = Vector2.ONE
		light.show()
	if attribute_texture:
		change_visual_by_attribute_type(resource.attribute_type)
		attribute_texture.visible = true
	if resource.is_consume:
		modulate.a = .5



# 加载 Buff 资源
func load_buff_resource(resource: BuffResource) -> void:
	if name_lable:
		name_lable.text = resource.name
	if card_image:
		card_image.hide()
	if description:
		description.text = resource.description
	# Buff 不显示消耗和底图等
	if cost:
		cost.visible = false
	if attribute_texture:
		attribute_texture.visible = false
	if light:
		light.hide()
	if card_bottom:
		card_bottom.texture = preload("res://assets/textures/card_bottom_picture/buff_picture.png")
		card_bottom.scale = Vector2.ONE*1.15*1.15

func change_visual_by_quality(quality:int) -> void:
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
			

func change_visual_by_attribute_type(attribute_type:int) -> void:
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
			
