class_name Fader
extends TextureRect
static var class_name_: String = "Fader"


@export var duration: float = 0.25

@onready var tween: Tween
@export var audio_streams: Array[AudioStreamMP3]
@onready var sound_swipe: AudioStreamPlayer = %sound_swipe

signal on_full_faded
var is_on_full_faded_emitted: bool = false


var fade_methods:Dictionary[String, Callable] = \
{
	"fade_from_black" : fade_from_black, 
	"fade_to_black" : fade_to_black,
}


func _ready() -> void:
	visible = true
	pass
	

func call_fade_method_from_name(method_name: String) -> void:
	fade_methods[method_name].call()
	pass


func fade_from_black() -> void:
	tween = get_tree().create_tween()
	tween.tween_method(_fade, 1.0, 0.0, duration)
	_emit_on_full_faded()
	tween.finished.connect(_reset_fader)
	pass
	
	
func fade_to_black() -> void:
	tween = get_tree().create_tween()
	tween.tween_method(_fade, 0.0, 1.0, duration)
	tween.finished.connect(_emit_on_full_faded)
	tween.finished.connect(_reset_fader)
	tween.finished.connect(	sound_swipe.play)
	pass


func _fade(_value: float) -> void:
	material.set("shader_parameter/fade", _value)
	pass


func _emit_on_full_faded() -> void:
	on_full_faded.emit()
	is_on_full_faded_emitted = true
	pass
	

func _reset_fader() -> void:
	tween = null
	is_on_full_faded_emitted = false
	pass
	
