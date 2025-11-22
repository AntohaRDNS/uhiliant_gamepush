extends Node
class_name Character

@export var curve: Curve

@onready var character_image: TextureRect = $character_background/character_image
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var label: RichTextLabel = $character_background/Label
var tween: Tween


func _ready() -> void:
	curve.bake()
	pass


func level_up(_question_number: int, _character_image: Texture2D) -> void:
	tween = get_tree().create_tween().bind_node(self)
	tween.tween_method(_level_up_step, 0.0, 1.0, 0.5)
	character_image.texture = _character_image
	label.text = "LVL " + str(_question_number)
	
	await get_tree().create_timer(0.35).timeout
	audio_stream_player.play()
	pass
	
	
func _level_up_step(_value: float) -> void:
	var value_from_curve = curve.sample_baked(_value)
	var scale = Vector2(value_from_curve, value_from_curve)
	label.scale = scale
	character_image.scale = scale
	pass
