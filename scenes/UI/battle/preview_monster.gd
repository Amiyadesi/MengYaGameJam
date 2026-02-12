extends CanvasLayer

@export var battle:CardGameManager

@onready var monster_texture: TextureRect = %MonsterTexture
@onready var name_label: RichTextLabel = %NameLabel
@onready var health_label: RichTextLabel = %HealthLabel
@onready var atk_label: RichTextLabel = %AtkLabel
@onready var defend_label: RichTextLabel = %DefendLabel
@onready var skill_label: RichTextLabel = %SkillLabel
@onready var animation_player: AnimationPlayer = $"../AnimationPlayer"
@onready var return_button: Button = $ReturnButton
@onready var monster_2_texture: TextureRect = $PanelContainer3/Monster2Texture
@onready var name_2_label: RichTextLabel = $PanelContainer4/ScrollContainer/VBoxContainer/Name2Label
@onready var health_2_label: RichTextLabel = $PanelContainer4/ScrollContainer/VBoxContainer/Health2Label
@onready var atk_2_label: RichTextLabel = $PanelContainer4/ScrollContainer/VBoxContainer/Atk2Label
@onready var defend_2_label: RichTextLabel = $PanelContainer4/ScrollContainer/VBoxContainer/Defend2Label
@onready var skill_2_label: RichTextLabel = $PanelContainer4/ScrollContainer/VBoxContainer/Skill2Label
@onready var panel_container_4: PanelContainer = $PanelContainer4
@onready var panel_container_3: PanelContainer = $PanelContainer3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	battle.enemy_resource_chosen.connect(show_enemy.bind(1),CONNECT_ONE_SHOT)
	
	return_button.pressed.connect(close)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func open() -> void:
	visible = true
	var tween = create_tween()
	tween.set_parallel()
	for i in get_children():
		tween.tween_property(i,"modulate:a",1,.3).from(0)

func close() -> void:
	var tween = create_tween()
	tween.set_parallel()
	for i in get_children():
		tween.tween_property(i,"modulate:a",0,.3).from(1)
	await get_tree().create_timer(.3).timeout
	visible = false
	animation_player.play("enter_3")

func show_enemy(resource:EnemyBattleResource,num:int) -> void:
	if num == 1:
		monster_texture.texture = resource.enemyTexture
		name_label.append_text(resource.enemyName)
		health_label.append_text(str(resource.health))
		atk_label.append_text(str(resource.damage))
		defend_label.append_text(str(resource.defend))
		skill_label.append_text(resource.skill_description)
		battle.enemy_resource_chosen.connect(show_enemy.bind(2),CONNECT_ONE_SHOT)
	elif num == 2:
		panel_container_3.show()
		panel_container_4.show()
		monster_2_texture.texture = resource.enemyTexture
		name_2_label.append_text(resource.enemyName)
		health_2_label.append_text(str(resource.health))
		atk_2_label.append_text(str(resource.damage))
		defend_2_label.append_text(str(resource.defend))
		skill_2_label.append_text(resource.skill_description)
