extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var enemies = get_all_enemy(_user)
	for enemy in enemies:
		_user.add_dot_quadrilateral(enemy,1)
