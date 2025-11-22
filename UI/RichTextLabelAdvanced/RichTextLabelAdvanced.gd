extends RichTextLabel
class_name RichTextLabelAdvanced
static var class_name_: String = "RichTextLabelAdvanced"


signal label_text_printed
var duration: float = 5; 
const TEXT_LENGHT_MAX: int = 800

@onready var audio_source_player: AudioStreamPlayer = %AudioStreamPlayer
@onready var timer: Timer = %Timer

@export var delay: float = 0.0;


func print_text(_text: String) -> void:
	timer.start(delay)
	await timer.timeout
	
	audio_source_player.play()
	
	text = _text.to_upper()
	var text_lenght: int = text.length()
	var speed_coof: float = float(text_lenght) / float(TEXT_LENGHT_MAX)
	visible_ratio = 0
	var tween: Tween = create_tween()
	tween.tween_property(self, "visible_ratio", 1, duration * speed_coof)
	tween.play()
	await tween.finished
	
	audio_source_player.stop()
	label_text_printed.emit()
	pass


func on_screen_complite() -> void:
	#clean_text()
	pass


# call from Main with call_group()
func clean_text() -> void:
	audio_source_player.stop()
	text = "" 
