class_name Answer
extends Control
static var class_name_: String = "Answer"

signal button_pressed(args)

@onready var button: ButtonAdvancedAnswer = %ButtonAdvancedAnswer
@onready var label: RichTextLabel = %Label


var answer_data: AnswerData
@onready var coins_parent: Control = %ButtonAdvancedAnswer/%coins_parent


func _onready() -> void:
	pass


func initialize_answer(_answer_data: AnswerData) -> void:
	
	answer_data = _answer_data
	label.text = _answer_data.answer.to_upper()
	
	if(answer_data.answer.length() == 0):
		_activation_toggle(false)
	else:
		_activation_toggle(true)
	pass
	

func on_button_pressed() -> void:
	
	# play button sound -------------------------------------------
	if(answer_data.mood == AnswerData.Mood.NEGATIVE):
		button.play_negative()
	elif(answer_data.mood == AnswerData.Mood.NEUTRAL):
		button.play_neutral()
	elif(answer_data.mood == AnswerData.Mood.POSITIVE):
		button.play_positive()
		
	# emit signal to ScreenQuizz -----------------------------------
	button_pressed.emit(answer_data)
	pass


func _activation_toggle(is_active: bool) -> void:
	if(is_active):
		modulate = Color.WHITE
		button.enable_button()
		pass
	else:
		modulate = Color.TRANSPARENT
		button.disable_button()
		pass
	pass
