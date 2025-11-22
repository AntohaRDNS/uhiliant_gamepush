class_name ScreenData
var class_name_: String = "ScreenData"

enum ScreenTypes\
{
	Quizz,       # 0
	GameOver,    # 1
	End          # 2
}

var csv_row_idx: int = 0
var number: float = -1.0
var screen_type: ScreenTypes
var character_image: Texture2D
var main_image: Texture2D
var main_voice: AudioStreamMP3
var pause_time: float = 0.0
var description: String = ""
var question: String = ""
var answer_datas: Array[AnswerData]


func _init(_csv_row_idx: int = 0, _number: float = 0.0, _screen_type: ScreenTypes = ScreenTypes.Quizz, _character_image: Texture2D = null, _main_image: Texture2D = null, _main_voice: AudioStream = null, _pause_time: float = 0.0, _description: String = "", _question: String = "", _answer_datas: Array[AnswerData] = []) -> void:
	csv_row_idx = _csv_row_idx
	screen_type = _screen_type
	character_image = _character_image
	number = _number
	main_image = _main_image
	main_voice = _main_voice
	pause_time = _pause_time
	description = _description
	question = _question
	answer_datas = _answer_datas
	pass
