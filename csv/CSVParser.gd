# csv file structure
# ------------------------------------------------------------
# REAL   | READ
# CSV    | CSV
# IDX    | IDX
# ------------------------------------------------------------
# 1      |  -       | TYPE | NUMBER | DESCRIPTION ...    - TITLE ROW
# 2      |  0       |  0   |   0                         - START SCREEN
# 3      |  1       |  4   |   0.1
# 4      |  2       |  3   |   0.2
# 5      |  3       |  5   |   1
#.....
# ------------------------------------------------------------

# csv readen (1 row) data structure
# ------------------------------------------------------------
# csv_data = array of arrays 
# [{}, {}, {}] - each element is row data
# {"column_1_name" : "name", "column_2_name" : 3, "column_3_name" : 100}
# ------------------------------------------------------------

extends Node
class_name CSVParser
var class_name_: String = "CSVParser"


@onready var csv_data = load("res://csv/csv_data.csv").records

@onready var web_downloader: WebDownloaderAdvanced = %WebDownloader
static var ROWS_COUNT: int = 0
static var QUESTIONS_COUNT: int = 0

@onready var csv_row_idx_current: int = 0: # current csv row
	set(value_new):
		csv_row_idx_current = max(0, value_new)
	get:
		return csv_row_idx_current
	
# CSV HEADERS 
const CSV_ROW_IDX: String = "CSV_ROW_IDX"
const NUMBER: String = "NUMBER"
const TYPE: String = "TYPE"
const DESCRIPTION: String = "DESCRIPTION"
const QUESTION: String = "QUESTION" 
const ANSWER_A: String = "ANSWER A"
const ANSWER_A_BONUS: String = "ANSWER A BONUS"
const ANSWER_A_RESULT: String = "ANSWER A RESULT"
const ANSWER_B: String = "ANSWER B"
const ANSWER_B_BONUS: String = "ANSWER B BONUS"
const ANSWER_B_RESULT: String = "ANSWER B RESULT"
const ANSWER_C: String = "ANSWER C"
const ANSWER_C_BONUS: String = "ANSWER C BONUS"
const ANSWER_C_RESULT: String = "ANSWER C RESULT"
const ANSWER_D: String = "ANSWER D"
const ANSWER_D_BONUS: String = "ANSWER D BONUS"
const ANSWER_D_RESULT: String = "ANSWER D RESULT"


func _ready() -> void :
	# total rows count
	ROWS_COUNT = csv_data.size()
	# calculate number of questions (rows with 4 type)
	for i in ROWS_COUNT:
		if(csv_data[i][TYPE] == ScreenData.ScreenTypes.Quizz):
			QUESTIONS_COUNT = QUESTIONS_COUNT + 1
		pass
	pass	


func get_current_row_data() -> ScreenData:
	var data = csv_data[csv_row_idx_current]
	return await _construct_screen_data(data)


# increase after save game
func increase_row_current_idx( ) -> void:
	if (csv_row_idx_current >= ROWS_COUNT):
		return
	csv_row_idx_current += 1	
	pass


func _construct_screen_data(row_data) -> ScreenData:
	var row: Dictionary = row_data 
	
	var csv_row_idx: int = row_data[CSV_ROW_IDX]
	var screen_type: int = row[TYPE]
	var number: float = _ensure_float(row[NUMBER])
		
	var descrition: String = row[DESCRIPTION]
	var question: String = row[QUESTION]
	
	var answer_a_data: AnswerData = AnswerData.new(AnswerData.Letters.A, row[ANSWER_A], _ensure_float(row[ANSWER_A_BONUS]), row[ANSWER_A_RESULT])
	var answer_b_data: AnswerData = AnswerData.new(AnswerData.Letters.B, row[ANSWER_B], _ensure_float(row[ANSWER_B_BONUS]), row[ANSWER_B_RESULT])
	var answer_c_data: AnswerData = AnswerData.new(AnswerData.Letters.C, row[ANSWER_C], _ensure_float(row[ANSWER_C_BONUS]), row[ANSWER_C_RESULT])
	var answer_d_data: AnswerData = AnswerData.new(AnswerData.Letters.D, row[ANSWER_D], _ensure_float(row[ANSWER_D_BONUS]), row[ANSWER_D_RESULT])

	var answer_datas: Array[AnswerData] = [answer_a_data, answer_b_data, answer_c_data, answer_d_data]
	
	var image: Texture2D
	var audio: AudioStreamMP3
	
	if (screen_type == ScreenData.ScreenTypes.End || screen_type == ScreenData.ScreenTypes.InfoButton || screen_type == ScreenData.ScreenTypes.Quizz):
		# load image from web
		image = await web_downloader.load_texture(number)
	
	if (screen_type == ScreenData.ScreenTypes.Info || screen_type == ScreenData.ScreenTypes.InfoButton || screen_type == ScreenData.ScreenTypes.Quizz):
		# load audio from web
		audio = await web_downloader.load_audio(number)
		
	var screen_data: ScreenData = ScreenData.new(screen_type, csv_row_idx, number, image, audio, descrition, question, answer_datas)
	return screen_data
	

# if value in table is String => number not set
func _ensure_float(_value) -> float:
	if(_value is String):
		return -1
	else:
		return _value
