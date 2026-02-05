extends CharacterBattle

class_name PlayerBattle


func _ready() -> void:
	add_to_group("PlayerBattle")
	max_health = 100
	await  get_tree().create_timer(randf_range(0,1)).timeout
	var tween =create_tween()
	tween.set_loops()
	tween.tween_property(self,"position:y",position.y-20,1)
	tween.tween_property(self,"position:y",position.y+20,1)
	
	
func _physics_process(_delta: float) -> void:
	if health == 0:
		queue_free()
