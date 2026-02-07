extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	get_card_and_change_cost(_user,0)
