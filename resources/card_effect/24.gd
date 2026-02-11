extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var dot_triangle_count = _target.dot_triangle
	if dot_triangle_count >= 1:
		_user.add_dot_triangle(_target,3)
	else:
		_user.add_dot_triangle(_target,2)
