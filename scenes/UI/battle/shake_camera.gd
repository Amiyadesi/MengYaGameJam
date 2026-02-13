extends Camera2D

@onready var _original_offset: Vector2 = offset
var _shake_amount: float = 0.0
var _shake_duration: float = 0.0
var _shake_timer: float = 0.0


func _process(delta: float) -> void:
	if _shake_timer > 0:
		_shake_timer -= delta
		if _shake_timer <= 0:
			# 振动结束，恢复原始位置
			offset = _original_offset
		else:
			# 在振动期间，随机偏移相机
			var shake_offset = Vector2(
				randf_range(-_shake_amount, _shake_amount),
				randf_range(-_shake_amount, _shake_amount)
			)
			offset = _original_offset + shake_offset


func shake(damage: int) -> void:
	# 获取设置中的振动强度（0.0-1.0）
	var shake_strength: float = SaveManager.current_setting.get("ShakeStrength", 0.5)
	
	# 如果振动强度为0，则不振动
	if shake_strength <= 0:
		return
	
	# 根据伤害值和设置强度计算振动幅度
	# 基础振动幅度 = 伤害值 * 0.5，再乘以设置强度
	_shake_amount = damage * shake_strength
	
	# 限制最大振动幅度
	_shake_amount = min(_shake_amount, 20.0)
	
	# 振动持续时间：基础0.2秒 + 伤害相关时间
	_shake_duration = 0.2 + (damage * 0.01)
	_shake_duration = min(_shake_duration, 0.5)  # 最大持续0.5秒
	
	# 重置振动计时器
	_shake_timer = _shake_duration
