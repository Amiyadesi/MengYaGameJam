extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.weak += 1
	_target.bleeding = true
