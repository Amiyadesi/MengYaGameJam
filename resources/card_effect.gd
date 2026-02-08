extends Node


class_name CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	pass


func get_cards(_user:PlayerBattle,count:int):
	var manager = _user.get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	manager.get_cards_from_pile(count)


func get_card_and_change_cost(_user:PlayerBattle,new_cost:int):
	var manager = _user.get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	manager.get_card_from_pile_and_change_cost(new_cost)


func get_all_cards_hold(_user:PlayerBattle) -> Array[Card]:
	var manager = _user.get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	var cards = manager.get_all_cards() as Array[Card]
	return cards


func change_all_cards_cost(_user:PlayerBattle,new_cost:int):
	var cards = get_all_cards_hold(_user)
	for _card in cards:
		_card.cardCost = new_cost


func get_all_enemy(_user:PlayerBattle) -> Array[EnemyBattle]:
	var manager = _user.get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	var enemies = manager.EnemyGroup
	return enemies


func get_cards_left_count(_user:PlayerBattle) -> int:
	var manager = _user.get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	var count = manager.draw_pile.pile.size()
	return count
