extends EnemyAction




func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	match number:
		1:
			_target.get_buff("weak",2)
			_user.add_dot_triangle(_target,1)
			_user.extra_triangle_frequency += 2
			
		2:
			heal(_user,1)
			
		3:
			_user.health -= 10
			_user.get_buff("strength",1)
		
		
	await _user.get_tree().create_timer(0.5).timeout
	_user.actionFinish.emit()
