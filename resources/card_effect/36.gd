extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	if _target.dot_quadrilateral >= 1:
		_user.expenses += 2
	else :
		_user.expenses += 1
		
