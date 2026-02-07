extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	if _target.dot_triangle >= 1:
		_target.extra_triangle_base_damage += 3
	else:
		_user.add_dot_triangle(_target,3)
