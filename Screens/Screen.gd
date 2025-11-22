class_name Screen
extends Control
static var class_name_: String = "Screen"

@onready var timer: Timer = %Timer
var screen_data: ScreenData
signal on_screen_complite()
@onready var audio_stream_player: AudioStreamPlayerAdvanced = %audio_stream_player
@onready var buttons

var _is_initialized: bool = false


func initialize_screen(_screen_data: ScreenData):
	screen_data = _screen_data
	
	buttons = Helpers.get_all_children_of_type(self, ButtonAdvanced.class_name_)
	
	# initialize buttons
	for b in buttons:
		b.initialize_button()
			
	visible = true
	pass


func disable_screen() -> void:
	visible = false
	audio_stream_player.stop()
	pass


func _screen_complite(_fader_method_name: String = "fade_flash") -> void:	
	on_screen_complite.emit()
	pass
