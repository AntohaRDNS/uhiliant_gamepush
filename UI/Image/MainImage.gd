class_name MainImage
extends TextureRect


@onready var animation_player: AnimationPlayer  = %AnimationPlayer
var duration: float = 10.0 
	

func initialize_main_image(_texture: ImageTexture) -> void:
	texture = _texture
	animate_image_offset()
	pass
	

func animate_image_offset() -> void:
	animation_player.stop()
	animation_player.play("offset")
	pass
