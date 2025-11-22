extends Button
class_name ButtonAdvanced
static var class_name_: String = "ButtonAdvanced" 


@export var animation_curve: Curve

@onready var audio_stream_player_standart: AudioStreamPlayer = %audio_stream_player_standart
@onready  var animation_player: AnimationPlayer = %AnimationPlayer
@export var audio_streams_hover: AudioStreamRandomizer
@export var audio_streams_click: AudioStreamInteractive = preload("uid://deqeu5ynhh3fg")# click_start, click_end

var colors: PackedColorArray = [Color.GREEN, Color.YELLOW, Color.RED]


func initialize_button()-> void:
	enable_button()
	pass


func disable_button() -> void:
	disabled = true
	pass


func enable_button() -> void:
	disabled = false
	animation_player.play("default")
	pass


func on_button_hover() -> void:
	if(disabled):
		return
		
	audio_stream_player_standart.stream = audio_streams_hover
	audio_stream_player_standart.play()
	
	animation_player.play("hover")
	pass
	

func on_button_unhover() -> void:
	if(disabled):
		return
	
	animation_player.play("unhover")
	pass


func on_button_down() -> void:
	audio_stream_player_standart.stream = audio_streams_click.get_clip_stream(0)
	audio_stream_player_standart.play()
	
	animation_player.play("pressed")
		
	pass
	
	
func on_button_up() -> void:
	if(disabled || !is_inside_tree()):
		return
	
	if(!audio_stream_player_standart.is_inside_tree()):
		return
	audio_stream_player_standart.stream = audio_streams_click.get_clip_stream(1)
	audio_stream_player_standart.play()
	
	pass
	

func on_button_pressed() -> void:	
	if button_group == null:
		return;
	
	# disable all buttons in group
	for b in button_group.get_buttons():
		(b as ButtonAdvanced).disable_button() 
		pass
	pass
	
	
func call_autoload_function_by_name(_function_name: String, _autoload_name: String = "Main") -> void:
	var callable
	if(_autoload_name == "Main"):
		callable = Callable(Main, _function_name)
	elif(_autoload_name == "BridgeController"):
		callable = Callable(BridgeController, _function_name)
	callable.call()
	pass
