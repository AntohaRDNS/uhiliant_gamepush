class_name ProgressBarAdvanced
extends Control
static var class_name_: String = "ProbressBarAdvanced"


@onready var tween: Tween
@onready var progres_bar: TextureProgressBar =  %progress_bar
@onready var label_2: RichTextLabel = %label_2
var duration: float = 0.5


func _enter_tree() -> void:
	
	await self.ready
	
	progres_bar.value = 0
	progres_bar.max_value = 100
	_set_label_text(0)
	

func _ready() ->void:
	pass	
	

func calculate_progress(_question_number: int) -> void:
	
	var final_value = remap(_question_number, 1, CSVParser.QUESTIONS_COUNT, 1, 100)
	progres_bar.value = final_value
	_set_label_text(final_value)
	pass
	
	
func _set_label_text(_value: int) -> void:
	label_2.text = str(_value) + " ПРОЦЕНТОВ"
	pass
