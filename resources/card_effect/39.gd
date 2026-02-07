extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.extra_quadrilater_percentage += 0.1
	_target.keep_dot_quadrilateral = 999
