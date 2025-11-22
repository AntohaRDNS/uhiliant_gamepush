extends Node
class_name SignalCombiner
var class_name_: String = "SignalCombiner"


signal on_all_signals_received 

var signals_names:Dictionary[String, bool] = \
{
	#signal_one : false, 
	#signal_two : false
}


func _init(_signals: Array[Signal]) -> void:
	# add signal-bool pairs to dictionary
	for s in _signals:
		s.connect(_on_signal_received.bind(s.get_name()))
		signals_names[s.get_name()] = false
		pass
	pass


func _on_signal_received(signal_name: String):
	signals_names[signal_name] = true
	if _all_signals_received():
		on_all_signals_received.emit()
		pass
	pass


func _all_signals_received():
	for s in signals_names: 
		if signals_names[s] == false:
			return false
	return true
