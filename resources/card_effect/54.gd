extends CardEffect


func trigger(_user:PlayerBattle,_target:CharacterBattle):
	var count = 0
	if _target.dot_triangle >= 1:
		count += 1
	
	if _target.dot_quadrilateral >= 1:
		count += 1
	
	if count == 2:
		_target.weak += 1
		_target.bleeding = true
	
	elif count == 1:
		_target.bleeding = true
	
	else :
		return
