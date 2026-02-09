extends EnemyAction




func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	_user.weak = false

	match number:
		1:
			_user.add_dot_quadrilateral(_target,2)

		2:
			_target.get_buff("weak",2)

		3:
			_user.add_dot_quadrilateral(_target,1)
			_user.settlement_dot_quadrilateral()
		
		
	await _user.get_tree().create_timer(0.5).timeout
	_user.actionFinish.emit()
