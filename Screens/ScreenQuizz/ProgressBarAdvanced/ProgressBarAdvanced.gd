class_name ProgressBarAdvanced
extends Control
static var class_name_: String = "ProbressBarAdvanced"


@onready var tween: Tween
@onready var progres_bar: TextureProgressBar =  %progress_bar
@onready var label_1: Label = %label_1
@onready var label_2: Label = %label_2
var duration: float = 0.5


func _ready() ->void:
	progres_bar.value = 0
	progres_bar.max_value = CSVParser.QUESTIONS_COUNT
	_set_label_text(0)
	pass	
	

func calculate_progress(_question_number: int) -> void:
	var final_value = clamp(_question_number - 1, 0, CSVParser.QUESTIONS_COUNT)
	tween = get_tree().create_tween()
	tween.tween_property(progres_bar, "value", final_value, duration).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.play()
	await tween.finished
	_set_label_text(final_value)
	pass
	
	
func _set_label_text(_value: int) -> void:
	label_2.text = str(_value) + " %"
	pass
