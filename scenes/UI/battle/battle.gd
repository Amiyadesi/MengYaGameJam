extends Control

#class_name CardGameManager


signal p_stageFinish
signal e_stageFinish


var Player:PlayerBattle
var EnemyGroup:Array[EnemyBattle]
var is_in_battle:bool

@export var player_spawn_point:Control
@export var enemy_spawn_line:Line2D


func _ready() -> void:
	add_to_group("CardGameManager")
	init_Player("normal_player")

	init_enemy_group(["normal_enemy","normal_enemy"])
	
	p_stageFinish.connect(_on_p_stage_finish)
	e_stageFinish.connect(_on_e_stage_finish)
	await GameEvent.chosen_event
	is_in_battle = true



func init_Player(player_name:String) -> void:
	var _player:CharacterBattle
	if player_name == "normal_player":
		_player = preload("res://scenes/Node2d/character_in_battle/player/player.tscn").instantiate()

	if _player == null:
		return
		
	add_child(_player)
	_player.position = player_spawn_point.position
	Player = _player


func init_enemy_group(enemy_name_group:Array[String]) -> void:
	EnemyGroup.clear()
	var enemy_count = 0
	for enemy_name in enemy_name_group:
		var new_enemy:EnemyBattle = null
		if enemy_name == "normal_enemy":
			new_enemy = preload("res://scenes/Node2d/character_in_battle/enemy/enemy.tscn").instantiate() as EnemyBattle
			new_enemy.resource = preload("res://resources/enemy_battle_resourse/0.tres")
			new_enemy.init_enemy()
			add_child(new_enemy)
			EnemyGroup.append(new_enemy)

		if new_enemy != null:
			enemy_count += 1


	if enemy_count <= 0:
		return
	
	var positions = calculate_enemy_positions_on_line(enemy_count,enemy_spawn_line)
	
	for i in range(enemy_count):

		EnemyGroup[i].global_position = positions[i]


func calculate_enemy_positions_on_line(enemy_count:int,spawn_line:Line2D) -> Array[Vector2]:
	var positions:Array[Vector2] = []
	# 1. 获取Line2D起点（index=0）和终点（index=最后1个）的本地坐标
	var start_local = spawn_line.points[0]
	var end_local = spawn_line.points[spawn_line.points.size() - 1]
	
	var line_length = start_local.distance_to(end_local)

	var line_direction = (end_local - start_local).normalized()

  
	if enemy_count == 1:
		# 情况1：1个敌人 → 站线段中点
		var mid_local = (start_local + end_local) / 2
		positions.append(mid_local)
	else:
		var segment_count = enemy_count + 1  # 总等份数（如2个敌人=3等份，3个=4等份）
		var segment_length = line_length / segment_count  # 每个等份的长度（间距）
		
		# 遍历生成每个敌人的本地坐标
		for i in enemy_count:
			# 第i个敌人的偏移距离 = (i+1) * 单等份长度（从起点后1等份开始）
			var offset_distance = (i + 1) * segment_length
			# 计算本地坐标 = 起点 + 方向向量 * 偏移距离
			var enemy_local = start_local + line_direction * offset_distance
			positions.append(enemy_local)

	for i in positions.size():
		positions[i] = spawn_line.to_global(positions[i])

	return positions


func _physics_process(_delta: float) -> void:
	if is_in_battle:
		stage_machine()




enum gameStage{
	change,
	handle_BUFF,
	start,
	during,
	over,
	enemy
}


var current_stage:gameStage = gameStage.change
var next_stage:gameStage = gameStage.handle_BUFF


func stage_machine():
	match current_stage:
		gameStage.change:
			
			match next_stage:
				gameStage.handle_BUFF:
					pass
				
				gameStage.start:
					pass
				
				gameStage.during:
					pass
				
				gameStage.over:
					pass
				
				gameStage.enemy:
					print("敌人的回合")
					enemies_action()

		
			current_stage = next_stage
		
		gameStage.handle_BUFF:

			stage_change(gameStage.start)
			
			pass
		
		gameStage.start:
			print("我的回合开始，回费,抽卡")
			Player.expenses = Player.max_expenses
			get_cards_from_pile(1)
			############
			stage_change(gameStage.during)
			pass

		gameStage.during:
			
			pass
		
		gameStage.over:
			###############
			stage_change(gameStage.enemy)
			pass
		
		gameStage.enemy:
			pass




func stage_change(_next_stage:gameStage)->void:
	next_stage = _next_stage
	current_stage = gameStage.change 


@export var draw_pile:CardPile
@export var card_desk:CardDesk


func add_new_card(cardresourse,to_desk,appearPos)->Node: #drawPile为生成卡牌的坐标
	var cardToAdd

	cardToAdd=preload("res://scenes/UI/CARD/cards/cards.tscn").instantiate() as Card
	
	cardToAdd.global_position = appearPos.global_position
	cardToAdd.z_index = 10
	 
	to_desk.add_card(cardToAdd)
	cardToAdd.cardResource = cardresourse
	

	return cardToAdd



func get_cards_from_pile(quantity:int):
	for i in range(quantity):
		if draw_pile.pile.size() > 0 and card_desk.card_count() < 10:
			var pile = draw_pile.pile
			var count = pile.size()
			var a = randi_range(0,count-1)
			var card_resource = pile[a]
			add_new_card(card_resource,card_desk,draw_pile)
			draw_pile.pile.remove_at(a)


func get_card_from_pile_and_change_cost(new_cost:int):
	if draw_pile.pile.size() > 0 and card_desk.card_count() < 10:
		var pile = draw_pile.pile
		var count = pile.size()
		var a = randi_range(0,count-1)
		var card_resource = pile[a]
		add_new_card_and_change_cost(card_resource,card_desk,draw_pile,new_cost)

		draw_pile.pile.remove_at(a)


func add_new_card_and_change_cost(cardresourse,to_desk,appearPos,new_cost:int)->Node: #drawPile为生成卡牌的坐标
	var cardToAdd

	cardToAdd=preload("res://scenes/UI/CARD/cards/cards.tscn").instantiate() as Card
	
	cardToAdd.global_position = appearPos.global_position
	cardToAdd.z_index = 10
	 
	to_desk.add_card(cardToAdd)
	cardToAdd.cardResource = cardresourse
	cardToAdd.cardCost = new_cost

	return cardToAdd



func get_all_cards() -> Array[Card]:
	var cards = get_tree().get_nodes_in_group("card")
	return cards


func enemies_action():
	var enemy_array = EnemyGroup

	_recursive_enemy_action(enemy_array, 0)


func _recursive_enemy_action(enemy_array: Array, index: int):
	if index >= enemy_array.size():
		e_stageFinish.emit()
		return
	# 处理当前索引的敌人
	var current_enemy = enemy_array[index]


	if is_instance_valid(current_enemy) and current_enemy.has_signal("action") and current_enemy.has_signal("actionFinish"):
		current_enemy.action.emit()
		await current_enemy.actionFinish
	# 行动完成后，索引+1，递归处理下一个敌人
	_recursive_enemy_action(enemy_array, index + 1)


func _on_p_stage_finish() -> void:
	if current_stage == gameStage.during:
		stage_change(gameStage.over)


func _on_e_stage_finish() -> void:
	if current_stage == gameStage.enemy:
		
		if is_instance_valid(Player):
			Player.TurnFinish.emit()
		for enemy in EnemyGroup:
			if is_instance_valid(enemy):
				enemy.TurnFinish.emit()
			else:
				EnemyGroup.erase(enemy)
		stage_change(gameStage.start)



func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("3"):
		get_cards_from_pile(1)
	elif event.is_action_pressed("4"):
		p_stageFinish.emit()
	elif event.is_action_pressed("2"):
		e_stageFinish.emit()
