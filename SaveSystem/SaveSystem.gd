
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

@export var save_file_name: String = "save_data"
#var main 
const TURNS_TO_ROLL_BACK: int = 5
const TURNS_TO_SAVE: int = 92
var data_at_each_turn: Array = [] # nested array [[row_number, moneys], [row_number, moneys]] 
var is_roll_back_to_n_turns: bool = false


func initialize_save_system(_main: Main, _csv_parser: CSVParser) -> void:
	main = _main
	csv_parser = _csv_parser
	pass


func save_data(_current_row: int, _moneys: int) -> void:
	var data_at_turn: Array = [_current_row, _moneys]
	data_at_each_turn.push_back(data_at_turn)
	data_at_each_turn = data_at_each_turn.slice(0, TURNS_TO_SAVE)
	var data_at_each_turn_string = JSON.stringify(data_at_each_turn)
	Bridge.storage.set(save_file_name, data_at_each_turn_string, _on_save_data, Bridge.StorageType.LOCAL_STORAGE)
	pass


func _on_save_data(_success: bool) -> void:
	print("data saved")
	data_saved.emit()
	pass
	

func load_data(_is_roll_back_to_n_turns: bool = false) -> void:
	is_roll_back_to_n_turns = _is_roll_back_to_n_turns
	Bridge.storage.get(save_file_name, _on_load_data, Bridge.StorageType.LOCAL_STORAGE)
	pass


func _on_load_data(_success: bool, _data_at_each_turn_string) -> void:
	if (!_success || !_data_at_each_turn_string):
		data_loaded.emit()
		return
	
		
	data_at_each_turn = JSON.parse_string(_data_at_each_turn_string)
	
	#print("BEFORE TRIM")
	#print("----------------------------------")
	#for d in data_at_each_turn:
		#print(d)
	#print("----------------------------------")

	if (!data_at_each_turn):
		assert(true, "saved file is null")
		data_loaded.emit()
		return
		
	if(is_roll_back_to_n_turns):
		var index_slice: int = data_at_each_turn.size() - TURNS_TO_ROLL_BACK
		index_slice = max(1, index_slice) # save data_at_each_turn 1st emelent  
		data_at_each_turn = data_at_each_turn.slice(0, index_slice)
		var data_at_each_turn_string = JSON.stringify(data_at_each_turn)
		Bridge.storage.set(save_file_name, data_at_each_turn_string, _on_save_data, Bridge.StorageType.LOCAL_STORAGE)
		pass


	#print("AFTER TRIM")
	#print("----------------------------------")
	#for d in data_at_each_turn:
		#print(d)
	#print("----------------------------------")
	
	var data_at_last_turn: Array = data_at_each_turn.pop_back()
		
	if (!data_at_last_turn):
		assert(true, "saved data is null")
		data_loaded.emit()
		return
		
	csv_parser.csv_row_idx_current = int(data_at_last_turn[0]) # load rows. 
	main.money_current = data_at_last_turn[1]
	
	data_loaded.emit()
	pass


func delete_data() -> void:
	Bridge.storage.delete(save_file_name, _on_delete_data, Bridge.StorageType.LOCAL_STORAGE)
	pass
	
	
func _on_delete_data(success: bool) -> void:
	print("data deleted")
	pass
