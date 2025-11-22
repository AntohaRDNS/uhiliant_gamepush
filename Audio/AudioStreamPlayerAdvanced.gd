extends AudioStreamPlayer
class_name AudioStreamPlayerAdvanced

@export var delay: float = 2.0
@export var fade_duration: float = 2.0
var volume_init: float
var tween: Tween
var is_initialized: bool = false


func _ready() -> void:
	if !is_initialized:
		volume_init = volume_db
		is_initialized = true
	pass


func play_advanced(audio: AudioStreamMP3) -> void:
	await get_tree().create_timer(delay).timeout
	stream = audio
	play()
	pass


func fade_in() -> void:
	tween = get_tree().create_tween()
	volume_db = 0
	tween.tween_property(self, "volume_db", volume_init, fade_duration)
	tween.play()
	pass
	

func fade_out() -> void:
	tween = get_tree().create_tween()
	volume_db = volume_init
	tween.tween_property(self, "volume_db", -100.0, fade_duration)
	tween.play()
	
	await tween.finished
	
	stop()
	volume_db = volume_init
	
	pass
