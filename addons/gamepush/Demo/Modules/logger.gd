extends Control

@onready var text_node := $"MarginContainer/HBoxContainer/Panel/VBoxContainer/Header/text"
@onready var text_node2 := $"MarginContainer/HBoxContainer/Panel/VBoxContainer/Header/text2"


func _on_main_menu_button_pressed():
	get_tree().change_scene_to_file("res://addons/gamepush/Demo/Demo.tscn")


func _on_info_pressed():
	GP.LoggerGP.info(text_node.text, text_node2.text)


func _on_warn_pressed():
	GP.LoggerGP.warn(text_node.text, text_node2.text)


func _on_error_pressed():
	GP.LoggerGP.error(text_node.text, text_node2.text)


func _on_log_pressed():
	GP.LoggerGP.log(text_node.text, text_node2.text)


func _on_info_array_pressed():
	GP.LoggerGP.info_array([text_node.text, text_node2.text])


func _on_warn_array_pressed():
	GP.LoggerGP.warn_array([text_node.text, text_node2.text])


func _on_error_array_pressed():
	GP.LoggerGP.error_array([text_node.text, text_node2.text])
