extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var cards = get_all_cards_hold(_user)
	for card in cards:
		if card.attribute_type == "线":
			card.queue_free()
			_user.expenses += 1
