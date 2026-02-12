extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.attack(_target,5)
	get_cards(_user,1)
