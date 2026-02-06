extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.keep_dot_triangle += 1
