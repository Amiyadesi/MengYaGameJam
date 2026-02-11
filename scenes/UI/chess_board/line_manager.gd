extends Node2D

class_name LineManager

const BoardLone :float = 1000.0



@export var line_num:int = 25

@onready var teample: Line2D = $AnimatedLine


var hor_lines:Array
var ver_lines:Array
var block_size:float

func _ready() -> void:
	return
	block_size = BoardLone/float(line_num)
	for i in range(0,line_num):
		var line2d = teample.duplicate(DUPLICATE_SCRIPTS)
		line2d.global_position.x += block_size*i
		ver_lines.append(line2d)
		add_child(line2d)
	for i in range(0,line_num):
		var line2d = teample.duplicate(DUPLICATE_SCRIPTS)
		line2d.global_position.y += block_size*i
		hor_lines.append(line2d)
		add_child(line2d)
	start()


func init_draw_board():
	block_size = BoardLone/float(line_num)
	for i in range(0,line_num):
		var line2d = teample.duplicate(DUPLICATE_SCRIPTS)
		line2d.global_position.x += block_size*i
		ver_lines.append(line2d)
		add_child(line2d)
	for i in range(0,line_num):
		var line2d = teample.duplicate(DUPLICATE_SCRIPTS)
		line2d.global_position.y += block_size*i
		hor_lines.append(line2d)
		add_child(line2d)
	start()


func start() -> void:
	for i in ver_lines.size():
		ver_lines[i].set_verline_animation(true,block_size)
	for i in hor_lines.size():
		hor_lines[i].set_horline_animation(true,block_size)
	
func close() -> void:
	for i in hor_lines.size():
		hor_lines[i].set_verline_animation(false,block_size)
	for i in ver_lines.size():
		ver_lines[i].set_horline_animation(false,block_size)
