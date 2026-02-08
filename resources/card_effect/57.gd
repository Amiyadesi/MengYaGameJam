extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.reduce_health(10)
	_target.get_buff("weak",3)
	_target.get_buff("bleeding",1)
