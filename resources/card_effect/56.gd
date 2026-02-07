extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.Strength += 1
	_user.rage = true
	_user.poison_tempering += 1
	_user.cut = true
	_user.dot_heal = true
	get_cards(_user,3)
	_user.expenses += 3
