extends Screen
class_name ScreenEnd


@onready var label: RichTextLabelAdvanced = %Label
const game_over_text: String = "ИГРА ОКОНЧЕНА! ПОЗДРАВЛЯЕМ! ВЫ ПРОШЛИ ЕЁ НА 100 ПРОЦЕНТОВ!"


func initialize_screen(_screen_data: ScreenData):
	super(_screen_data)
	label.print_text(game_over_text)
	
