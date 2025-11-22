extends Screen
class_name ScreenQuizz


@onready var answers = Helpers.get_all_children_of_type(self, Answer.class_name_)
@onready var description: RichTextLabelAdvanced = %description
@onready var question: RichTextLabelAdvanced = %question
@onready var image: MainImage = %Image
@onready var progress_bar: ProgressBarAdvanced = %progress_bar
@onready var coins_instancer: CoinsInstancer = %CoinsInstancer
@onready var coins_bonus_instancer: CoinsBounsInstancer = %CoinsBonusInstancer
@onready var result: ResultQuizz = %ResultQuizz

var question_number: int = 0


func initialize_screen(_screen_data: ScreenData) -> void:
	super(_screen_data)

	initialize_all_answers()
	
	question_number = _screen_data.number
	
	description.print_text(str(int(screen_data.number)) + ". " + screen_data.description)
	question.print_text(screen_data.question)
	image.initialize_main_image(screen_data.image)
	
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

	# run coins
	var coins_count: int = abs(round(float(_answer_data.answer_bonus) / float(Coin.value)))
	var coins_sign : int = 1 if _answer_data.mood >= 0 else -1
	coins_instancer.run_coins(answers[_answer_data.letter].coins_parent, coins_count, coins_sign)
	coins_bonus_instancer.run_coin_bonus(answers[_answer_data.letter].coins_parent, _answer_data.answer_bonus, _answer_data.mood)
	
	# wait all coins and coins particles  
	var signal_combiner: SignalCombiner = SignalCombiner.new([coins_instancer.on_coins_runned, coins_bonus_instancer.on_coin_bonus_runned])
	await signal_combiner.on_all_signals_received

	# show result screen
	result.initialize_and_show(_answer_data)
	audio_stream_player.fade_out()
	await result.result_closed

	_screen_complite()
	pass
