extends EnemyAction


func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	match number%_user.loop_length + 1:
		1:
			_user.refresh_intent("attack")
			_user.line_attack(_target,_user.damage)
			
	await _user.get_tree().create_timer(0.5).timeout
	_user.actionFinish.emit()
