extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var enemies = get_all_enemy(_user)
	for enemy in enemies:
		_user.line_attack(enemy,10)

	_user.health += 8
	PlayerData.point += 1
