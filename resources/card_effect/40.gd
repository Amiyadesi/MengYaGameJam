extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.add_dot_quadrilateral(_target,2)
	_user.expenses += 1
