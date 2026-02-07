extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	_target.get_buff("be_hit",0)
