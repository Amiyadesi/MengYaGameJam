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

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	battle.enemy_resource_chosen.connect(show_enemy)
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

func show_enemy(resource:EnemyBattleResource) -> void:
	monster_texture.texture = resource.enemyTexture
	name_label.append_text(resource.enemyName)
	health_label.append_text(str(resource.health))
	atk_label.append_text(str(resource.damage))
	defend_label.append_text(str(resource.defend))
	skill_label.append_text(resource.skill_description)
