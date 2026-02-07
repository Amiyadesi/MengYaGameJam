extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	change_all_cards_cost(_user,0)
