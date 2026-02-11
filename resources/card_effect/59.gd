extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var enemies = get_all_enemy(_user)
	for enemy in enemies:
		enemy.get_buff("weak",2)
