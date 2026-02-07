extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.keep_dot_triangle = 999
	if _target.fragile:
		_target.extra_triangle_frequency += 2
	else :
		_target.extra_triangle_base_damage += 1
