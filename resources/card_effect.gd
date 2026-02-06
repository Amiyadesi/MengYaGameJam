extends Node


class_name CardEffect


func trigger(_user:CharacterBattle,_target:CharacterBattle):
	pass

func get_cards(count:int):
	var manager = get_tree().get_first_node_in_group("CardGameManager") as CardGameManager
	manager.get_card_from_pile(count)


func get_buff(_target:CharacterBattle):
	pass
	
