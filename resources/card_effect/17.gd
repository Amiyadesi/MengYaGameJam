extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var card_card_left_count:int = get_cards_left_count(_user)
	_user.line_attack(_target,17 + card_card_left_count)
