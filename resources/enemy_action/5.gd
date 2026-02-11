extends EnemyAction


func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	_target.get_buff("bleeding",1)
	await _user.get_tree().create_timer(1).timeout
	
	match number%_user.loop_length + 1:
		1:
			_target.get_buff("weak",2)
			_user.refresh_intent("rectangle_dot")


		2:
			_user.add_dot_quadrilateral(_target,1)
			_user.refresh_intent("weak")
			
	await _user.get_tree().create_timer(0.5).timeout
	_user.actionFinish.emit()
