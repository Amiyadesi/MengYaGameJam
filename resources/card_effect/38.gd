extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.add_dot_quadrilateral(_target,1)
	_user.settlement_dot_quadrilateral()
