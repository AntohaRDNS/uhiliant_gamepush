@tool
class_name MainImage
extends TextureRect
	

func initialize_main_image(_texture: ImageTexture) -> void:
	texture = _texture
	pass
	

# execulte on scene reopen
func _ready() -> void:
	#if Engine.is_editor_hint():
	await get_tree().create_timer(1).timeout # wait scene update
	material.set("shader_parameter/NodeSize", size)
	pass
