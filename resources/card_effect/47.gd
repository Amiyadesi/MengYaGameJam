extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.add_dot_quadrilateral(_target,3)
	_target.keep_dot_quadrilateral = 999
	_user.expenses += 2
