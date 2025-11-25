
# saved array structure
# 
# [[3.0,100.0],[4.0,160.0],[5.0,170.0],[6.0,160.0],[7,200]]
#  CSV_REAL_IDX   |   MONEYS
# [3.0,               100.0]

extends Node
class_name SaveSystem

signal data_saved
signal data_loaded

var main: Main
var csv_parser: CSVParser

#@export var save_file_name: String = "save_data"
const save_data_field: String = "save_data" # GamePush save_data field name
 
#var main 
const TURNS_TO_ROLL_BACK: int = 5
const TURNS_TO_SAVE: int = 92
var data_at_each_turn: Array = [] # nested array [[row_number, moneys], [row_number, moneys]] 


func initialize(_main: Main, _csv_parser: CSVParser) -> void:
	main = _main
	csv_parser = _csv_parser
	pass


func save_data(_current_row: int, _moneys: int) -> void:
	
	if OS.get_name() != "Web":
		return
		
	print("SAVE")
	var data_at_turn: Array = [_current_row, _moneys]
	data_at_each_turn.push_back(data_at_turn)
	data_at_each_turn = data_at_each_turn.slice(0, TURNS_TO_SAVE)
	var data_at_each_turn_string: String = JSON.stringify(data_at_each_turn)
	GP.Player.set_value(save_data_field, data_at_each_turn_string)
	GP.Player.sync() # sync with GPCloud
	
	var d: String = GP.Player.get_value(save_data_field)  
	
	#Bridge.storage.set(save_file_name, data_at_each_turn_string, _on_save_data, Bridge.StorageType.LOCAL_STORAGE)
	data_saved.emit()
	pass


#func _on_save_data(_success: bool) -> void:
	#print("data saved")
	#pass
	

func load_data() -> void:
	print("LOAD")
	#Bridge.storage.get(save_file_name, _on_load_data, Bridge.StorageType.LOCAL_STORAGE)
	if(GP.Player.get_value(save_data_field) == null):
		delete_data()
		
	else:
		var _data_at_each_turn_string: String = GP.Player.get_value(save_data_field)
		data_at_each_turn = JSON.parse_string(_data_at_each_turn_string)
		
		var data_at_last_turn: Array = data_at_each_turn.pop_back()
		csv_parser.csv_row_idx_current = int(data_at_last_turn[0]) # load rows. 
		main.money_current = data_at_last_turn[1]
		
	data_loaded.emit()
	pass


#func _on_load_data(_success: bool, _data_at_each_turn_string) -> void:
	#if (!_success || !_data_at_each_turn_string):
		#data_loaded.emit()
		#return
	#
	#data_at_each_turn = JSON.parse_string(_data_at_each_turn_string)
	#
	##print("BEFORE TRIM")
	##print("----------------------------------")
	##for d in data_at_each_turn:
		##print(d)
	##print("----------------------------------")
#
	#if (!data_at_each_turn):
		#assert(true, "saved file is null")
		#data_loaded.emit()
		#return
	#
	#var data_at_last_turn: Array = data_at_each_turn.pop_back()
		#
	#if (!data_at_last_turn):
		#assert(true, "saved data is null")
		#data_loaded.emit()
		#return
		#
	#csv_parser.csv_row_idx_current = int(data_at_last_turn[0]) # load rows. 
	#main.money_current = data_at_last_turn[1]
	#
	#data_loaded.emit()
	#pass


func delete_data() -> void:
	GP.Player.set_value(save_data_field, "")
	GP.Player.sync() # sync with GPCloud
	print("data deleted")
	#Bridge.storage.delete(save_file_name, _on_delete_data, Bridge.StorageType.LOCAL_STORAGE)
	pass
