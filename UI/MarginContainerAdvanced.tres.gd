@tool
class_name MarginContainerAdvanced
extends MarginContainer

@export var margin_right: int = 100:
	set(new_value):
		margin_right = new_value
		_update_margin_left()
	get():
		return margin_right	

@export var margin_left: int = 100:
	set(new_value):
		margin_left = new_value
		_update_margin_left()
	get():
		return margin_left	
		
@export var margin_top: int = 100:
	set(new_value):
		margin_top = new_value
		_update_margin_left()
	get():
		return margin_top	

@export var margin_bottom: int = 100:
	set(new_value):
		margin_bottom = new_value
		_update_margin_left()
	get():
		return margin_bottom	


func _ready() -> void:
	_update_margin_left()
	pass
	

func _update_margin_left() -> void:
	add_theme_constant_override("margin_top", margin_top)
	add_theme_constant_override("margin_bottom", margin_bottom)
	add_theme_constant_override("margin_right", margin_right)
	add_theme_constant_override("margin_left", margin_left)
	pass
