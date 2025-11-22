class_name ScreenData
var class_name_: String = "ScreenData"

enum ScreenTypes\
{
	Start,      # 0
	End,			# 1
	GameOver,   # 2
	Info,       # 3
	InfoButton, # 4
	Quizz       # 5
}

var csv_row_idx: int = 0
var number: float = -1.0
var screen_type: ScreenTypes
var image: Texture2D
var audio: AudioStreamMP3
var description: String = ""
var question: String = ""
var answer_datas: Array[AnswerData]


func _init(_screen_type: ScreenTypes, _csv_row_idx: int = 0, _number: float = 0.0, _image: Texture2D = null, _audio: AudioStream = null, _description: String = "", _question: String = "", _answer_datas: Array[AnswerData] = []) -> void:
	csv_row_idx = _csv_row_idx
	screen_type = _screen_type
	number = _number
	image = _image
	audio = _audio
	description = _description
	question = _question
	answer_datas = _answer_datas
	pass
