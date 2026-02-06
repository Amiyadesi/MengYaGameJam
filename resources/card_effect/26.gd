extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.extra_triangle_frequency += 1
