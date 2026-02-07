extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var cards = get_all_cards_hold(_user) as Array[Card]
	var costs:Array[int]
	for card in cards:
		costs.append(card.cardCost)

	costs.shuffle()

	for i in range(cards.size()):
		cards[i].cardCost = costs[i]
