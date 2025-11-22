extends Screen
class_name ScreenGameOver


@onready var timer: Timer = %timer
@onready var label: RichTextLabelAdvanced = %label
const game_over_text: String = "ИГРА ОКОНЧЕНА"


func initialize_screen(_screen_data: ScreenData):
	super(_screen_data)
	
	timer.start(0.5)
	await timer.timeout
	
	await label.label_text_printed
	timer.start(0.5)
	await timer.timeout
	
	#on_screen_complite.emit()
