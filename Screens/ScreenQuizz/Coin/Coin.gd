extends Node2D
class_name Coin
static var class_name_: String = "Coin"

static var value: int = 10  
@onready var value_current: int = value  

@onready var animation_player: AnimationPlayer = %AnimationPlayer
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer


# scale
@export var animation_curve: Curve 
@onready var offset: Node2D = %offset
@onready var target_init: Control
@onready var area: Area2D = %Area2D


func initialize() -> void:
	target_init = get_parent()
	reset_coin(Vector2i.ZERO)
	pass


func run_coin(_target_start: Control, _target_final: Control, _fly_duration: float = 2.0, _sign: int = 1) -> void:
	reset_coin(_target_start.global_position)
	area.monitorable = true
	global_position = _target_start.global_position
	value_current *= _sign
	
	animation_player.play("coin_appear")
	audio_stream_player.play()
	
	position += Vector2(randf_range(-30, 30), randf_range(-30, 30))
	
	# tween_pos coin position
	var tween_pos: Tween = get_tree().create_tween();
	tween_pos.tween_property(self, "global_position", _target_final.global_position, _fly_duration).set_ease(tween_pos.EASE_OUT_IN).set_trans(tween_pos.TRANS_CUBIC)
	tween_pos.play()
	
	# tween_pos coin scale
	var tween_scale: Tween = get_tree().create_tween()
	tween_scale.tween_method(_scale_with_curve, 0.0, 1.0, _fly_duration)
	tween_scale.play()
	
	# await 1st tween
	await tween_pos.finished
	reset_coin(target_init.global_position)
	pass 
	

func _scale_with_curve(time_normalized: float) -> void:
	var scale_factor = animation_curve.sample_baked(time_normalized)
	offset.scale = Vector2.ONE * scale_factor
	pass
	
	
func reset_coin(position_start: Vector2) -> void: # 
	area.monitorable = false
	global_position = position_start
	offset.scale = Vector2.ZERO
	value_current = value
	animation_player.play("coin_default")
	pass
