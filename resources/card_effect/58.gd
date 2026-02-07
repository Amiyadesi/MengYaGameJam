extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.health += 10
