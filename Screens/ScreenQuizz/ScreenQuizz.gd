extends Screen
class_name ScreenQuizz


@onready var answers = Helpers.get_all_children_of_type(self, Answer.class_name_)
@onready var description: RichTextLabelAdvanced = %description
@onready var question: RichTextLabelAdvanced = %question
@onready var image: MainImage = %Image
@onready var progress_bar: ProgressBarAdvanced = %progress_bar
@onready var result_next: Result = %ResultNext
@onready var character: Character = %Character


func initialize_screen(_screen_data: ScreenData) -> void:
	super(_screen_data)
	
	if(screen_data != null and screen_data.main_voice != null):
		audio_stream_player.play_advanced_splitted_1st_part(screen_data.main_voice, screen_data.pause_time)
		pass
	
	description.print_text(str(int(screen_data.number)) + ". " + screen_data.description)
	question.print_text(screen_data.question)
	image.initialize_main_image(screen_data.main_image)
	
	initialize_all_answers()
	
	# level up character
	var question_number: int = _screen_data.number
	var character_image: Texture2D = _screen_data.character_image
	character.level_up(question_number, character_image)
	
	# update progress bar 
	progress_bar.calculate_progress(question_number)
	
	_is_initialized = true
	pass


func initialize_all_answers() -> void:
	var i = 0
	for a in answers:
	
		if(!_is_initialized): # initialize once
			a.button_pressed.connect(get_choice) 
			
		a.initialize_answer(screen_data.answer_datas[i]) #@export_range(0, 100) var value_: int = 1:
		i = i + 1
	pass


# called after button pressed 
func get_choice(_answer_data: AnswerData) -> void:
	Main.bonus_label.add_money(_answer_data.answer_bonus)
	
	if(screen_data != null and screen_data.main_voice != null and _answer_data.mood > 0.0):
		await audio_stream_player.play_advanced_splitted_2nd_part()
	else:	
		timer.start()
		await timer.timeout
	
	result_next.initialize_and_show()
	await result_next.result_closed
	_screen_complite()
	pass
