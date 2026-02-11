extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var enemies = get_all_enemy(_user)
	for i in range(2):
		for enemy in enemies:
			_user.line_attack(enemy,4)
