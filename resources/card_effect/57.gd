extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.reduce_health(10)
	_target.weak += 3
	_target.bleeding = true
