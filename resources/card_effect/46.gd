extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var extra = int(_user.max_health * 0.3)
	_user.max_health += extra
	_user.health += extra
	PlayerData.point += min(1,extra/8)
