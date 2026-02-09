extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.get_buff("weak",1)
	_target.get_buff("bleeding",1)
