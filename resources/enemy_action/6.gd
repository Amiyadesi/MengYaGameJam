extends EnemyAction


func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	match number%_user.loop_length + 1:
		1:
			_user.refresh_intent("attack")
			_user.Strength += 3
			await _user.get_tree().create_timer(1).timeout
			_user.line_attack(_target,_user.damage)

	await _user.get_tree().create_timer(0.5).timeout
	if is_instance_valid(_user):
		_user.actionFinish.emit()
