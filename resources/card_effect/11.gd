extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.attack(_target,3)
	get_cards(_user,2)
