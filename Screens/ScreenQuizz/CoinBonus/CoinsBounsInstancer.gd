# GOAL: instance AND control coin_bonus
extends Control
class_name CoinsBounsInstancer


signal on_coin_bonus_runned

@export var coin_bonus_scene: PackedScene
var coin_bonus: Control
var coin_bonus_label: Label
var tween_transform: Tween
var tween_font: Tween
var duration: float = 2.0
var font_color_init: Color
var scale_init: Vector2
var fly_height: float = 125


func _ready() -> void:
	initialize()
	pass


func initialize() -> void:
	coin_bonus = coin_bonus_scene.instantiate()
	coin_bonus.name = "coin_bonus"
	add_child(coin_bonus)
	coin_bonus_label = coin_bonus.get_child(0)
	font_color_init = coin_bonus.get_theme_color("font_color")
	scale_init = coin_bonus.scale
	reset_coin_bouns()
	pass
	
	
func run_coin_bonus(_target_start: Control, _answer_bonus: int, _coins_sign: int) -> void:
	coin_bonus.global_position = _target_start.global_position
	
	var coins_sign: String = "+" if _coins_sign > 0 else "-"
	coin_bonus_label.text = coins_sign + str(abs(_answer_bonus)) + " $"
	
	tween_transform = get_tree().create_tween()
	tween_transform.tween_method(_transform_animation, 0.0, 1.0, duration).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_SINE)
	
	tween_font = get_tree().create_tween()
	tween_font.tween_method(_font_animation, 0.0, 1.0, duration * 1.5).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CIRC)
	tween_font.finished.connect(reset_coin_bouns)
	pass 


func _font_animation(time_normalized: float) -> void:
	var font_color_current = lerp(font_color_init, Color.TRANSPARENT, time_normalized)
	coin_bonus_label.add_theme_color_override("font_color", font_color_current)	
	pass
	
	
func _transform_animation(time_normalized: float) -> void:	
	coin_bonus.scale = scale_init * time_normalized
	coin_bonus.position.y = - time_normalized * fly_height
	pass 

	
func reset_coin_bouns() -> void:
	on_coin_bonus_runned.emit()
	coin_bonus_label.text = ""
	coin_bonus_label.remove_theme_color_override("font_color")
	coin_bonus.position = Vector2.ZERO
	coin_bonus.scale = Vector2.ZERO
	pass
