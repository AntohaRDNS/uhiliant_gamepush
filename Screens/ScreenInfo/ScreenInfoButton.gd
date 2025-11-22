extends Screen
class_name ScreenInfoButton
#static var class_name_: String = "ScreenInfoButton"

@onready var label: RichTextLabelAdvanced = %label 
@onready var image: MainImage = %Image


func initialize_screen(_screen_data: ScreenData):
	super(_screen_data)
	label.print_text(screen_data.description)
	image.initialize_main_image(screen_data.image) 
	_is_initialized = true
	pass
	

func _screen_complite(_fader_method_name: String = "fade_flash"):
	super()
	audio_stream_player.fade_out()
	pass
