extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.dot_quadrilateral_non_lethal = true
	_user.add_dot_quadrilateral(_target,5)
	
