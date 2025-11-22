# csv file structure
# ------------------------------------------------------------
# REAL   | READ
# CSV    | CSV
# IDX    | IDX
# ------------------------------------------------------------
# 1      |  -       | SCREEN_TYPE | NUMBER | DESCRIPTION ...    - TITLE ROW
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

var csv_data
	
var web_downloader: WebDownloader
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
const SCREEN_TYPE: String = "SCREEN_TYPE"
const CHARACTER_IMAGE_IDX: String = "CHARACTER_IMAGE_IDX"
const DESCRIPTION: String = "DESCRIPTION"
const QUESTION: String = "QUESTION" 
const ANSWER_A: String = "ANSWER A"
const ANSWER_A_BONUS: String = "ANSWER A BONUS"
const ANSWER_B: String = "ANSWER B"
const ANSWER_B_BONUS: String = "ANSWER B BONUS"
const PAUSE_TIME: String = "PAUSE TIME"

const IMAGES_COUNT = 34


func initialize(_web_downloader: WebDownloader) -> void:
	web_downloader = _web_downloader
	csv_data = (func _load_csv_data(): 
		var path: String = "res://csv/csv_data.csv"
		return load(path).records).call()

	ROWS_COUNT = 0               # in not used => reset game rows_count x 2
	QUESTIONS_COUNT = 0          #                           questions_count x 2	
	ROWS_COUNT = csv_data.size()
	# calculate number of questions (rows with 4 type)
	for i in ROWS_COUNT:
		if(csv_data[i][SCREEN_TYPE] == ScreenData.ScreenTypes.Quizz):
			QUESTIONS_COUNT += 1
		
	pass


func _input(event):
	if (event is InputEventKey):
		if(event.keycode == KEY_H):
			csv_row_idx_current = 50
			pass
	pass
	

func _ready() -> void :
	pass


func get_current_row_data() -> ScreenData:
	var row_data = csv_data[csv_row_idx_current]
	return await _construct_screen_data(row_data)


# increase after save game
func increase_row_current_idx( ) -> void:
	if (csv_row_idx_current >= ROWS_COUNT):
		return
	csv_row_idx_current += 1
	csv_row_idx_current = wrap(csv_row_idx_current, 1, QUESTIONS_COUNT)	
	pass


func _construct_screen_data(_row_data) -> ScreenData:
	var row: Dictionary = _row_data 
	
	var csv_row_idx: int = _row_data[CSV_ROW_IDX]
	var number: float = _ensure_float(row[NUMBER])
	var screen_type: int = row[SCREEN_TYPE]
	var character_image_idx: int = row[CHARACTER_IMAGE_IDX]
		
	var descrition: String = row[DESCRIPTION]
	var pause_time: float = row[PAUSE_TIME]
	var question: String = row[QUESTION]
	
	var answer_a_data: AnswerData = AnswerData.new(AnswerData.Letters.A, row[ANSWER_A], _ensure_float(row[ANSWER_A_BONUS]))
	var answer_b_data: AnswerData = AnswerData.new(AnswerData.Letters.B, row[ANSWER_B], _ensure_float(row[ANSWER_B_BONUS]))
	var answer_datas: Array[AnswerData] = [answer_a_data, answer_b_data]
	
	var main_image: Texture2D
	var main_voice: AudioStreamMP3
	var character_image: Texture2D
	
	if (screen_type == ScreenData.ScreenTypes.Quizz):
		# load image from web
		var character_image_url = web_downloader.construct_character_image_url(character_image_idx)
		character_image = await web_downloader.load_image_png(character_image_url)
		
		var texture_number: int = wrapi(number, 1, IMAGES_COUNT)
		var image_url: String = web_downloader.construct_main_image_url(texture_number)
		main_image = await web_downloader.load_image_jpg(image_url)
		
		# load voice from web
		var voice_url: String = web_downloader.construct_main_voice_url(number)
		main_voice = await web_downloader.load_audio_mp3(voice_url)
	
	var screen_data: ScreenData = ScreenData.new(csv_row_idx, number, screen_type, character_image, main_image, main_voice, pause_time, descrition, question, answer_datas)
	return screen_data
	

# if value in table is String => number not set
func _ensure_float(_value) -> float:
	if(_value is String):
		return -1
	else:
		return _value
