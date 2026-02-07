extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_user.line_attack(_target,8)
	get_cards(_user,2)
