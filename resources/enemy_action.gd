extends Node

class_name EnemyAction



func trigger(_user:EnemyBattle,_target:CharacterBattle,number:int):
	match number % _user.loop_length + 1:
		1:
			pass
		2:
			pass
		3:
			pass
		4:
			pass

	await _user.get_tree().create_timer(0.5).timeout
	_user.actionFinish.emit()


func heal(_target:CharacterBattle,count:int):
	for i in range(count):
		if _target.dot_triangle >= 1:
			_target.dot_triangle -= 1
		if _target.dot_quadrilateral >= 1:
			_target.dot_quadrilateral -= 1
