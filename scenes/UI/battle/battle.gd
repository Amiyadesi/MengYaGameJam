extends Control

class_name CardGameManager

const BGM_NORMAL := preload("res://assets/music/battle.wav")
const BGM_SPECIAL := preload("res://assets/music/tatakai.wav")
const VICTORY_SFX := preload("res://assets/sfx/victory.wav")
const DEFEAT_SFX := preload("res://assets/sfx/victory.wav")



signal p_stageFinish
signal e_stageFinish
signal cardgameFinish
signal enemy_resource_chosen(resource:EnemyBattleResource)

var Player:PlayerBattle
var EnemyGroup:Array[EnemyBattle]

@export var bgm_stream_player:AudioStreamPlayer
@export var sfx_stream_player:AudioStreamPlayer
@export var chosen_screen:ChoseScreen
@export var player_spawn_point:Control
@export var enemy_spawn_line:Line2D
@export var shake_camera:Camera2D


var turn_count:int = 0:
	set(v):
		turn_count = v
		round_label.score_change(turn_count)


var score:int = 0:
	set(v):
		score = v
		score_label.score_change(score)

var score_multiplier:int = 1

@onready var global_point_lable: ScoreIndicator = %GlobalPointLable
@onready var round_label: ScoreIndicator = %RoundLabel
@onready var score_label: ScoreIndicator = %ScoreLabel
@onready var expenses_label: ScoreIndicator = %ExpensesLabel
@onready var end_round: Button = $EndRound

func _ready() -> void:
	# 记录进入战局次数
	PlayerData.battle_enter_count += 1
	add_to_group("CardGameManager")

	init_Player("0")
	
	init_random_enemy_group()
	if PlayerData.battle_enter_count == 3:
		PlayerData.battle_enter_count += 1

	score = 0
	turn_count = 0
	end_round.pressed.connect(p_stageFinish.emit)

	p_stageFinish.connect(_on_p_stage_finish)
	e_stageFinish.connect(_on_e_stage_finish)
	chosen_screen.chosen_event.connect(after_chosen.unbind(1))
	cardgameFinish.connect(on_card_game_finish)

func init_random_enemy_group() -> void:
	EnemyGroup.clear()
	
	# 计算目标难度系数 = 对局次数
	var target_coef = PlayerData.battle_enter_count
	
	# 生成怪物资源列表
	var enemy_resources = _generate_enemy_list(target_coef)
	
	# 按ID分组，为每一种怪物发送一次信号
	var enemies_by_id = {}
	for resource in enemy_resources:
		if not enemies_by_id.has(resource.id):
			enemies_by_id[resource.id] = true
			enemy_resource_chosen.emit(resource)
	
	# 创建怪物实例
	for resource in enemy_resources:
		var new_enemy = preload("res://scenes/Node2d/character_in_battle/enemy/enemy.tscn").instantiate() as EnemyBattle
		new_enemy.resource = resource
		add_child(new_enemy)
		EnemyGroup.append(new_enemy)
		new_enemy.lose_blood.connect(handle_score)
		
		# 连接敌人的lose_blood信号到相机振动
		if shake_camera:
			new_enemy.lose_blood.connect(shake_camera.shake)

	var positions = calculate_enemy_positions_on_line(EnemyGroup.size(), enemy_spawn_line)
	for i in range(EnemyGroup.size()):
		EnemyGroup[i].global_position = positions[i]


# 根据难度系数生成怪物组合
# T1(ID:3,6) coef=4, T2(ID:4,5) coef=2, T3(ID:1,2) coef=1
# 怪物最多3只，种类最多2种
func _generate_enemy_list(target_coef: int) -> Array:
	var selected_enemies = []
	var selected_types = {}  # 记录已选择的怪物类型
	var current_coef = 0
	
	var t1_ids = [3, 6]
	var t2_ids = [4, 5]
	var t3_ids = [1, 2]
	
	# 贪心策略：优先选择高难度怪物来达到目标系数
	# T1: 难度系数4
	while current_coef + 4 <= target_coef and selected_enemies.size() < 3:
		if selected_types.size() < 2 or 1 in selected_types:
			var id = t1_ids[randi() % t1_ids.size()]
			var resource = ResourceManager.get_enemy_resource_by_id(id)
			if resource:
				selected_enemies.append(resource)
				selected_types[1] = true
				current_coef += 4
			else:
				break
		else:
			break
	
	# T2: 难度系数2
	while current_coef + 2 <= target_coef and selected_enemies.size() < 3:
		if selected_types.size() < 2 or 2 in selected_types:
			var id = t2_ids[randi() % t2_ids.size()]
			var resource = ResourceManager.get_enemy_resource_by_id(id)
			if resource:
				selected_enemies.append(resource)
				selected_types[2] = true
				current_coef += 2
			else:
				break
		else:
			break
	
	# T3: 难度系数1
	while current_coef + 1 <= target_coef and selected_enemies.size() < 3:
		if selected_types.size() < 2 or 3 in selected_types:
			var id = t3_ids[randi() % t3_ids.size()]
			var resource = ResourceManager.get_enemy_resource_by_id(id)
			if resource:
				selected_enemies.append(resource)
				selected_types[3] = true
				current_coef += 1
			else:
				break
		else:
			break
	
	# 保底：至少生成1只怪物
	if selected_enemies.is_empty():
		var id = t3_ids[randi() % t3_ids.size()]
		var resource = ResourceManager.get_enemy_resource_by_id(id)
		if resource:
			selected_enemies.append(resource)
	
	return selected_enemies
	



func apply_score(amount:int) -> void:
	if turn_count >= 5:
		@warning_ignore("narrowing_conversion")
		score += (16 - turn_count) * 0.1 * amount
	else:
		score += amount

func handle_score(amount:int):
	apply_score(amount)

func add_score_multiplier(mult:int) -> void:
	if mult <= 0:
		return
	score_multiplier *= mult

func on_card_game_finish():#连接cardgamefinish信号
	sfx_stream_player.stream = VICTORY_SFX
	sfx_stream_player.play()
	score *= score_multiplier
	if BuffData.BuffArray["zhendeikongzhi"]:
		score *= 2
	if PlayerData.battle_enter_count <= 3:
		PlayerData.point += score/4
		return
	PlayerData.point += score/6
	
	
		
	

func after_chosen() -> void:
	for enemy in EnemyGroup:
		enemy.init_enemy()
	score_multiplier = 1
	if bgm_stream_player:
		bgm_stream_player.stream = BGM_SPECIAL if BuffData.BuffArray["sishengqikuo"] else BGM_NORMAL
		if not bgm_stream_player.playing:
			bgm_stream_player.play()
	if BuffData.BuffArray["yousheyoude_one"]:
		PlayerData.point += 10
		Player.max_expenses -= 1
	if BuffData.BuffArray["yousheyoude_two"]:
		PlayerData.point -= 10
		Player.max_expenses += 1
	Player.init_player()
	turn_count += 1

func init_Player(player_name:String) -> void:
	var _player:PlayerBattle
	if player_name == "0":
		_player = preload("res://scenes/Node2d/character_in_battle/player/player.tscn").instantiate() as PlayerBattle
		#_player.resource = preload("res://resources/enemy_battle_resourse/0.tres")
		

	if _player == null:
		return
		
	add_child(_player)
	Player = _player
	Player.expenses_change.connect(func(num: int):
		expenses_label.score_change(num)
		)
	Player.point_change.connect(func(num: int):
		global_point_lable.score_change(num)
		)

	Player.player_dead.connect(on_game_over)
	
	# 连接玩家的lose_blood信号到相机振动
	if shake_camera:
		Player.lose_blood.connect(shake_camera.shake)
	
	_player.position = player_spawn_point.position
 

func on_game_over() -> void:
	sfx_stream_player.stream = DEFEAT_SFX
	sfx_stream_player.play()
	await sfx_stream_player.finished
	############################
	get_tree().reload_current_scene()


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
	stage_machine()




enum gameStage{
	change,
	start,
	during,
	over,
	enemy,
	gamefinish
}


var current_stage:gameStage = gameStage.change
var next_stage:gameStage = gameStage.start


func stage_machine():
	match current_stage:
		gameStage.change:
			
			match next_stage:
				
				gameStage.start:
					pass

				gameStage.during:
					pass
				
				gameStage.over:
					pass
				
				gameStage.enemy:
					print("敌人的回合")
					turn_off_all_cards()
					
					enemies_action()
				
				gameStage.gamefinish:
					cardgameFinish.emit()


			current_stage = next_stage


		gameStage.start:
			print("我的回合开始，回费,抽卡")
			Player.expenses = Player.max_expenses
			get_cards_from_pile(3)
			turn_on_all_cards()
			############
			stage_change(gameStage.during)
			pass

		gameStage.during:
			if EnemyGroup.is_empty():
				stage_change(gameStage.gamefinish)
			pass
		
		gameStage.over:
			###############
			stage_change(gameStage.enemy)
			pass
		
		gameStage.enemy:
			if EnemyGroup.is_empty():
				stage_change(gameStage.gamefinish)




func stage_change(_next_stage:gameStage)->void:
	next_stage = _next_stage
	current_stage = gameStage.change 


@export var draw_pile:CardPile
@export var card_desk:CardDesk


func add_new_card(resource_id:int,to_desk,appearPos)->Node: #drawPile为生成卡牌的坐标
	var cardToAdd:Card

	cardToAdd=preload("res://scenes/UI/card/cards/cards.tscn").instantiate() as Card
	
	cardToAdd.global_position = appearPos.global_position
	cardToAdd.z_index = 10
	 
	to_desk.add_card(cardToAdd)
	
	var resource = ResourceManager.get_card_resource_by_id(resource_id)
	cardToAdd.cardResource = resource
	cardToAdd.add_to_group("card")

	return cardToAdd



func get_cards_from_pile(quantity:int):
	for i in range(quantity):
		if draw_pile.pile.size() > 0:
			var pile = draw_pile.pile
			var count = pile.size()
			var a = randi_range(0,count-1)
			var card_resource = pile[a]
			add_new_card(card_resource,card_desk,draw_pile)
			draw_pile.pile.remove_at(a)


func get_card_from_pile_and_change_cost(new_cost:int):
	if draw_pile.pile.size() > 0:
		var pile = draw_pile.pile
		var count = pile.size()
		var a = randi_range(0,count-1)
		var resource_id:int = pile[a]
		add_new_card_and_change_cost(resource_id,card_desk,draw_pile,new_cost)

		draw_pile.pile.remove_at(a)


func add_new_card_and_change_cost(resource_id,to_desk,appearPos,new_cost:int)->Node: #drawPile为生成卡牌的坐标
	var cardToAdd

	cardToAdd=preload("res://scenes/UI/card/cards/cards.tscn").instantiate() as Card
	
	cardToAdd.global_position = appearPos.global_position
	cardToAdd.z_index = 10
	 
	to_desk.add_card(cardToAdd)
	
	var resource_path:String = "res://resources/card_resourse/" + str(resource_id) + ".tres"
	var cardresource = load(resource_path)
	cardToAdd.cardResource = cardresource
	
	
	
	cardToAdd.cardCost = new_cost

	return cardToAdd



func get_all_cards() -> Array[Card]:
	var nodes = get_tree().get_nodes_in_group("card")
	var cards:Array[Card]
	for i in nodes:
		cards.append(i)
	return cards


func turn_off_all_cards():
	var cards = get_all_cards()
	for card in cards:
		card.button.disabled = true


func turn_on_all_cards():
	var cards = get_all_cards()
	for card in cards:
		card.button.disabled = false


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
		current_enemy.action.emit(turn_count)
		await current_enemy.actionFinish
	# 行动完成后，索引+1，递归处理下一个敌人
	_recursive_enemy_action(enemy_array, index + 1)


func _on_p_stage_finish() -> void:
	if current_stage == gameStage.during:
		stage_change(gameStage.over)


func _on_e_stage_finish() -> void:
	if current_stage == gameStage.enemy:
		print("enemy回合结束")
		if is_instance_valid(Player):
			Player.TurnFinish.emit()
		for enemy in EnemyGroup:
			if is_instance_valid(enemy):
				enemy.TurnFinish.emit()
			else:
				EnemyGroup.erase(enemy)
		if BuffData.BuffArray["woxihuanni"]:
			for enemy in EnemyGroup:
				enemy.extra_quadrilater_percentage += 0.1
		if EnemyGroup.is_empty():
			stage_change(gameStage.gamefinish)
		else:
			stage_change(gameStage.start)
	turn_count += 1



func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("3"):
		get_cards_from_pile(1)
