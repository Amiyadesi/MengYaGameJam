extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var enemies = get_all_enemy()
	for enemy in enemies:
		enemy.weak += 2
