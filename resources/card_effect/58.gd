extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.health += 6
	var manager = _user.get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	if manager:
		manager.apply_score(6)
