extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.add_dot_triangle(_target,3)
	_target.extra_triangle_base_damage += 1
