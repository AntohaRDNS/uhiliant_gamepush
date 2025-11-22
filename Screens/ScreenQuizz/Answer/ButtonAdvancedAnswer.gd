extends ButtonAdvanced
class_name ButtonAdvancedAnswer
#static var class_name_: String = "ButtonAdvancedAnswer" 

@onready var audio_stream_player_impact: AudioStreamPlayer = $audio_stream_player_impact
@export var audio_streams_impact: AudioStreamInteractive

@onready var stylebox_default: StyleBoxFlat = get_theme_stylebox("normal")
@onready var color_highlight: Color

var tween: Tween
var tween_duration: float = 1

	
func play_negative() -> void:
	audio_stream_player_impact.stream = audio_streams_impact.get_clip_stream(0)
	audio_stream_player_impact.play()
	
	tween = get_tree().create_tween()
	color_highlight = Color(0.849, 0, 0.285)
	tween.tween_method(_stylebox_animation, 0.0, 1.0, tween_duration)
	
	pass


func play_neutral() -> void:
	audio_stream_player_impact.stream = audio_streams_impact.get_clip_stream(1)
	audio_stream_player_impact.play()
	
	tween = get_tree().create_tween()
	color_highlight = Color.ORANGE
	tween.tween_method(_stylebox_animation, 0.0, 1.0, tween_duration)
	
	pass


func play_positive() -> void:
	audio_stream_player_impact.stream = audio_streams_impact.get_clip_stream(2)
	audio_stream_player_impact.play()
	
	tween = get_tree().create_tween()
	color_highlight = Color.YELLOW
	tween.tween_method(_stylebox_animation, 0.0, 1.0, tween_duration)
	
	pass

func _stylebox_animation(time_normalized: float) -> void:
	
	var s: StyleBoxFlat = StyleBoxFlat.new()
	s.set_corner_radius_all(stylebox_default.corner_radius_bottom_left)
	
	var time_curved = animation_curve.sample_baked(time_normalized)
	var color_current = lerp(stylebox_default.bg_color, color_highlight, time_curved)
	s.bg_color = color_current
	add_theme_stylebox_override("focus", s)

	pass 
