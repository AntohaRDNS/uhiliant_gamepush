class_name BonusLabel
extends Control
var class_name_: String = "BonusLabel"


signal money_changed(money)

@export var curve: Curve
@onready var area: Area2D = %Area2D
@onready var bonus_label_count: RichTextLabel = %bonus_label_count
var scale_default: float = 1.0
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer_

var moneys: int = 0:
	get():
		return moneys
				
var tween: Tween

var color_default: Color = Color.WHITE
var color_highlight: Color = Color.YELLOW


func initialize(_money_start: int) -> void:
	moneys = 0
	add_money(_money_start)
	pass
	

func on_area_entered(_area: Area2D) -> void:
	if _area.is_in_group("coins"):
		var coin: Coin = _area.get_parent() as Coin
		add_money(coin.value_current)

		tween = get_tree().create_tween()
		tween.tween_method(_scale_text, 0.0, 1.0, 0.2)
		tween.play()
		
		audio_stream_player.play()		
		money_changed.emit(moneys)
		pass
	pass 


func add_money(_moneys: int) -> void:
	moneys += _moneys
	moneys = max(moneys, 0)
	var text: String = " " + "%04d" % [moneys] + " $"
	bonus_label_count.text = text
	pass


func _scale_text(_time_normalized: float) -> void:
	var time_sampled = curve.sample_baked(_time_normalized)
	#bonus_label_count.add_theme_font_size_override("normal_font_size", font_size_default + (time_sampled * 20))
	var scale_new = scale_default + (time_sampled * 0.75)
	bonus_label_count.scale = Vector2(scale_new, scale_new)
	bonus_label_count.self_modulate = color_default.lerp(Color.YELLOW, time_sampled)
	pass 
