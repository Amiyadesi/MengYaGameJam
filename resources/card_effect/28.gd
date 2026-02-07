extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.add_dot_triangle(_target,1)
	_target.keep_dot_triangle = 999
	
