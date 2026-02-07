extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	if _target.dot_quadrilateral >= 1:
		_user.expenses += 1
	else :
		_user.add_dot_quadrilateral(_target,3)
