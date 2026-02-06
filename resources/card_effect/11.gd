extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.attack(_target,2)
	get_cards(1)
