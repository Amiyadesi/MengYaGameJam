extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.add_dot_quadrilateral(_target,3)
	_target.settlement_dot_quadrilateral()
