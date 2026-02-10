extends EnemyAction




func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	if number % 2 == 0:
		_user.dot_quadrilateral -= 2
		_user.dot_triangle -= 2
	
	match number%(_user.loop_length + 1):
		1:
			_user.add_dot_triangle(_target,2)
			_user.refresh_intent("heal")
			
		2:
			heal(_user,2)
			
			if _target.be_hit == true:
				_user.refresh_intent("triangle_dot")
			else:
				_user.refresh_intent("aimming")
		
		3:
			if _target.be_hit == true:
				_user.add_dot_triangle(_target,2)
			else:
				_target.get_buff("be_hit",1)
			_user.refresh_intent("triangle_dot")
			


	await _user.get_tree().create_timer(0.5).timeout
	_user.actionFinish.emit()
