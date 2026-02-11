extends EnemyAction




func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	_user.weak = -99

	match number%_user.loop_length + 1:
		1:
			_user.add_dot_quadrilateral(_target,2)
			_user.refresh_intent("weak")

		2:
			_target.get_buff("weak",2)
			_user.refresh_intent("rectangle_dot")

		3:
			_user.add_dot_quadrilateral(_target,1)
			_user.settlement_dot_quadrilateral()
			_user.refresh_intent("rectangle_dot")
		
		
	await _user.get_tree().create_timer(0.5).timeout
	_user.actionFinish.emit()
