extends Control
class_name Result
static var class_name_: String = "Result"


signal result_opened(args)
signal result_closed(args)

@export var audio_stream_player: AudioStreamPlayer # %onready not work!
@onready var animation_player: AnimationPlayer = %AnimationPlayer
@onready var timer: Timer = %Timer

var is_hidden: bool = false


func initialize_and_show(_answer_data = null, _pause: bool = true) -> void:
	
	result_opened.emit(_pause)
	
	# reset is_hidden
	is_hidden = false
		
	# show plate
	animation_player.play("show")
	animation_player.queue("idle") # start loop animation
	await animation_player.animation_finished
		
	pass


func close() -> void:
	is_hidden = true
	# hide plate
	animation_player.stop() # stop loop animation
	animation_player.play("hide")
	await animation_player.animation_finished
	result_closed.emit(false)
	pass

	


func _on_resume_game_button_pressed() -> void:
	pass # Replace with function body.
