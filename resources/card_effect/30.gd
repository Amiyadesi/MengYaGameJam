extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.health -= 10
	var enemies = get_all_enemy(_user) as Array[EnemyBattle]
	for enemy in enemies:
		_user.add_dot_triangle(enemy,2)
		enemy.keep_dot_triangle = 999
