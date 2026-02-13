extends CharacterBody2D

class_name CharacterBattle

const FloatText := preload("res://scenes/UI/organ/floating_text.tscn")

signal lose_blood(amount:int)


signal TurnFinish


@export var aimingArea:AimingArea
@export var sprite:Sprite2D



@export var max_health:int = 100
@onready var health: int = max_health: set = on_health_be_set
		
		

@onready var rage_color: ColorRect = $RageColor
@onready var poision_particles_2d: GPUParticles2D = $PoisionParticles2D
@onready var vulnerable_particles_2d: GPUParticles2D = $VulnerableParticles2D
@onready var weak_tex: Sprite2D = $WeakTex
@onready var blood_tex: Sprite2D = $BloodTex
@onready var target_tex: Sprite2D = $TargetTex
@onready var defend: StateContainer = $StateContainer/Defend


@onready var dot_triangle_container: StateContainer = $StateContainer/DotTriangle
@onready var dot_quadrilateral_container: StateContainer = $StateContainer/DotQuadrilateral
@onready var power: StateContainer = $StateContainer/Power

var damage:int = 0


var shield: int = 0:
	set(v):
		v = max(0,v)
		shield = v
		if defend:
			defend.set_lable(v)


func _ready() -> void:
	TurnFinish.connect(on_TurnFinish)
	(rage_color.material as ShaderMaterial).set_shader_parameter("sample_tex",sprite.texture)


var Strength:int = 0:
	set(v):
		Strength = v
		power.set_lable(v)

var rage:bool = false:#怒火
	set(v):
		rage = v
		if rage:
			(rage_color.material as ShaderMaterial).set_shader_parameter("sample_tex",sprite.texture)
			rage_color.show()
		else:
			rage_color.hide()

var weak:int = 0:
	set(v):
		weak = v
		if v > 0:
			weak_tex.show()
		else:
			weak_tex.hide()


func apply_damage(target:CharacterBattle, value:int, damage_type:String = "generic", bypass_shield:bool = false) -> void:
	var new_value = value
	if damage_type == "line":
		if weak:
			new_value -= 1
		if Strength > 0:
			new_value += Strength
		if rage:
			new_value *= 2
			rage = false
		if target is EnemyBattle:
			if BuffData.BuffArray["yiqiaobutong"]:
				new_value += 1
			if BuffData.BuffArray["nihenyongo"]:
				new_value += 2
			if BuffData.BuffArray["rangnifeiqilai"]:
				new_value *= 3
			if BuffData.BuffArray["yidianjiutong"]:
				new_value *= 2
	elif damage_type == "attack":
		if Strength > 0:
			new_value += Strength

	if new_value <= 0:
		return

	if bypass_shield:
		target.reduce_health(new_value)
		return

	if target.shield > 0:
		target.shield -= new_value
	if new_value > target.shield:
		new_value -= target.shield
		target.reduce_health(new_value)


func line_attack(target:CharacterBattle,value:int):
	apply_damage(target, value, "line", false)



func under_attack(value:int):
	apply_damage(self, value, "generic", false)


func under_line_attack(value:int):
	apply_damage(self, value, "generic", false)


var dot_triangle:int = 0:
	set(v):
		dot_triangle = max(0,v)
		dot_triangle_container.set_lable(v+extra_dot_triangle)
var extra_dot_triangle:int = 0
var poison_tempering:int = 0:
	set(v):
		poison_tempering = v
		if v > 0:
			poision_particles_2d.emitting = true
		else:
			poision_particles_2d.emitting = false



var cut:bool = false #使三角和四边都加点数，不清零,割伤


func add_dot_triangle(target:CharacterBattle,value:int):
	if target is PlayerBattle:
		if BuffData.BuffArray["hajimidepieshi_one"]:
			return


	var new_value = value
	if extra_dot_triangle > 0:
		new_value += extra_dot_triangle
	
	if cut:
		new_value += 2
	
	
	if poison_tempering > 0:
		new_value += poison_tempering
		poison_tempering = 0

	target.get_dot_triangle(new_value)


var dot_heal:bool = false #减少负面状态


var bleeding:bool = false:
	set(v):
		bleeding = v
		if v:
			blood_tex.show()
		else:
			blood_tex.hide()

func get_dot_triangle(value:int):
	var new_value = value
	
	if bleeding:
		new_value += 2
		
	if dot_heal:
		new_value -= 1
		dot_heal = false
	

########################################

	dot_triangle += new_value


var dot_quadrilateral:int = 0:
	set(v):
		dot_quadrilateral = max(0,v)
		dot_quadrilateral_container.set_lable(v+extra_dot_quadrilateral)
var extra_dot_quadrilateral:int = 0
var dot_quadrilateral_non_lethal:bool = false


func add_dot_quadrilateral(target:CharacterBattle,value:int):
	if target is PlayerBattle:
		if BuffData.BuffArray["hajimidepieshi_two"]:
			return
			
			
	var new_value = value
	if extra_dot_quadrilateral > 0:
		new_value += extra_dot_quadrilateral
	
	if cut:
		new_value += 2
	
	if poison_tempering > 0:
		new_value += poison_tempering
		poison_tempering = 0

	target.get_dot_quadrilateral(new_value)



func get_dot_quadrilateral(value:int):
	var new_value = value
	
	if bleeding:
		new_value += 2

	if dot_heal:
		new_value -= 1
		dot_heal = false

	dot_quadrilateral += new_value



var extra_triangle_base_damage:int = 0
var fragile:bool = false:
	set(v):
		fragile = v
		if v:
			vulnerable_particles_2d.emitting = true
		else:
			vulnerable_particles_2d.emitting = false
var extra_triangle_frequency:int = 0


var be_hit:bool = false:#瞄准,被瞄准
	set(v):
		be_hit = v
		if v:
			target_tex.show()
		else:
			target_tex.hide()

var keep_dot_triangle:int = 0
var keep_dot_quadrilateral:int = 0


func settlement_dot_triangle():
	if BuffData.BuffArray["yilingzhihuo"]:
		extra_triangle_frequency += 1
	
	if dot_triangle <= 0:
		return

	var base_damage:= 1
	
	if BuffData.BuffArray["songlijiusong"]:
		base_damage += 1

	if extra_triangle_base_damage > 0:
		base_damage += extra_triangle_base_damage

	if fragile:
		base_damage += 1
		fragile = false
	
	if be_hit:
		base_damage *= 2


	var frequency:= 3
	frequency *= dot_triangle
	if extra_triangle_frequency > 0:
		frequency += dot_triangle * extra_triangle_frequency

	for i in range(frequency):
		under_attack(base_damage)
	
	if keep_dot_triangle > 0:
		keep_dot_triangle -= 1
		return
	
	dot_triangle = 0


var extra_quadrilater_percentage:float:
	set(v):
		v = minf(v,0.9)
		extra_quadrilater_percentage = v


func settlement_dot_quadrilateral():
	if dot_quadrilateral <= 0:
		return
		
	var percentage = 0.1 + extra_quadrilater_percentage
	
	if self is EnemyBattle && BuffData.BuffArray["jiegou"]:
		extra_quadrilater_percentage += 0.05

	if be_hit:
		percentage += 0.1


	var base_damage = max_health * percentage

	var frequency = dot_quadrilateral
	var non_lethal = dot_quadrilateral_non_lethal

	for i in range(frequency):
		var damage = base_damage

		if non_lethal and damage >= health:
			damage = max(health - 1, 0)

		if damage <= 0:
			break
		under_attack(damage)
	
	
	if keep_dot_quadrilateral > 0:
		keep_dot_quadrilateral -= 1
	
	dot_quadrilateral = 0
	if non_lethal:
		dot_quadrilateral_non_lethal = false




func attack(target:CharacterBattle,value:int):#此attack不受护盾阻挡
	apply_damage(target, value, "attack", true)








func reduce_health(value:int):
	var new_value = value
#可以加免伤逻辑计算new_value

	if new_value > health:
		new_value = health
	
	# 玩家和敌人受伤都发出lose_blood信号用于触发相机震动
	lose_blood.emit(new_value)
	
	var float_text := FloatText.instantiate()
	float_text.global_position = self.global_position - Vector2(0,30)
	get_tree().current_scene.add_child(float_text)
	float_text.start(str(new_value))
	health -= new_value


func get_buff(buff_name:String,count:int):
	match buff_name:
		"Strength":
			Strength += count

		"poison_tempering":
			poison_tempering += count

		"rage":
			rage = true


		"bleeding":
			if self is PlayerBattle and BuffData.BuffArray["hajimidepieshi_three"]:
				return
			bleeding = true


		"weak":
			if self is PlayerBattle and BuffData.BuffArray["hajimidepieshi_four"]:
				return
			weak += count


		"be_hit":
			if self is PlayerBattle and BuffData.BuffArray["hajimidepieshi_five"]:
				return
			be_hit = true

func on_health_be_set(v:int) -> void:
	v = clampi(v,0,max_health)
	if health == v:
		return
	health = v

func flash() -> void:
	var tween = create_tween()
	var origin_modulate = sprite.modulate
	tween.tween_property(sprite,"modulate",Color(10,10,10,1),.3)
	tween.tween_property(sprite,"modulate",origin_modulate,.3)
	

func on_TurnFinish():#结算一轮

	settlement_dot_triangle()
	settlement_dot_quadrilateral()

	if Strength >= 1:
		Strength -= 1
	
	if weak > 0:
		weak -= 1
	
	bleeding = false
	return
