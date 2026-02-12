extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.extra_triangle_base_damage += 3
	get_cards(_user,1)
