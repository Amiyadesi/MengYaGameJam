extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var manager = _user.get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	if manager:
		manager.add_score_multiplier(2)
