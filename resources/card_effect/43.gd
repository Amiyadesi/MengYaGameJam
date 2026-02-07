extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.settlement_dot_quadrilateral()
	_user.expenses += 3
