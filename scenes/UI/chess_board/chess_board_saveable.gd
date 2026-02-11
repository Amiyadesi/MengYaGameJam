extends SaveableComponent
class_name ChessBoardSaveable

@export var target_path: NodePath = NodePath("..")

func get_save_data() -> Dictionary:
	var board = _get_board()
	if board and board.has_method("get_save_payload"):
		return board.get_save_payload()
	return {}

func apply_save_data(data: Dictionary) -> void:
	var board = _get_board()
	if board and board.has_method("apply_save_payload"):
		board.apply_save_payload(data)

func _get_board() -> Node:
	if target_path == NodePath(""):
		return null
	return get_node_or_null(target_path)
