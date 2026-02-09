extends EnemyAction




func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	match number:
		1:
			_user.add_dot_triangle(_target,2)
			_user.refresh_intent("heal")
			
		2:
			heal(_user,2)
			_user.refresh_intent("triangle_dot")
		
		3:
			if _target.be_hit == true:
				_user.add_dot_triangle(_target,2)
			else:
				_target.add_buff("be_hit",1)
			


	await _user.get_tree().create_timer(0.5).timeout
	_user.actionFinish.emit()
