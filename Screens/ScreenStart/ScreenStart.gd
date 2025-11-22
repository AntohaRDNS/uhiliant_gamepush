extends Screen
class_name ScreenStart


func initialize_screen(_screen_data: ScreenData):
	super(_screen_data)
	_is_initialized = true
	audio_stream_player.play()
	pass
	

func _screen_complite(_fader_method_name: String = "fade_flash"):
	super()
	audio_stream_player.fade_out()
	pass
