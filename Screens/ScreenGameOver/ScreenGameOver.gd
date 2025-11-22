extends Screen
class_name ScreenGameOver


@onready var label: RichTextLabelAdvanced = %Label
const game_over_text: String = "ИГРА ОКОНЧЕНА"


func initialize_screen(_screen_data: ScreenData):
	super(_screen_data)
	label.print_text(game_over_text)
