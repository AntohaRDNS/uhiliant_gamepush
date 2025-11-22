extends AudioStreamPlayer
class_name AudioStreamPlayerAdvanced

@export var delay: float = 2.0
@export var fade_duration: float = 2.0
var volume_init: float
var tween: Tween
var is_initialized: bool = false
var pause_time: float
@onready var timer_splitted: Timer = $timer_splitted


func _ready() -> void:
	if !is_initialized:
		volume_init = volume_db
		is_initialized = true
	pass


func play_advanced(_audio: AudioStreamMP3) -> void:
	await get_tree().create_timer(delay).timeout
	AudioServer.register_stream_as_sample(_audio)
	stream = _audio
	play()

	pass
	

func play_advanced_splitted_1st_part(_audio: AudioStreamMP3, _pause_time: float):
	await get_tree().create_timer(delay).timeout
	AudioServer.register_stream_as_sample(_audio)
	stream = _audio
	pause_time = _pause_time
	play()
	timer_splitted.start(pause_time)
	await timer_splitted.timeout
	stop()
	pass


func play_advanced_splitted_2nd_part():
	if(timer_splitted != null && !timer_splitted.is_stopped()):
		timer_splitted.stop()
		
	play(pause_time)
	await finished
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
