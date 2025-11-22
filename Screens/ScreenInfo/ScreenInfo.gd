extends Screen
class_name ScreenInfo
#static var class_name_: String = "ScreenInfo"

@onready var timer: Timer = %timer
@onready var label: RichTextLabelAdvanced = %label


func initialize_screen(_screen_data: ScreenData):
	super(_screen_data)
	
	label.print_text(screen_data.description)
	await label.label_text_printed
	
	timer.start()
	await timer.timeout
	
	on_screen_complite.emit()
	
	_is_initialized = true
	pass
