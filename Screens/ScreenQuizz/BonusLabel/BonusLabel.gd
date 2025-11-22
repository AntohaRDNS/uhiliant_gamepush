class_name BonusLabel
extends Control
var class_name_: String = "BonusLabel"


@onready var bonus_label_count: RichTextLabel = %bonus_label_count
var scale_default: float = 1.0

var moneys: int = 0:
	get():
		return moneys
				

var color_default: Color = Color.WHITE
var color_highlight: Color = Color.YELLOW


func initialize(_money_start: int) -> void:
	moneys = 0
	add_money(_money_start)
	pass


func add_money(_moneys: int) -> void:
	moneys += _moneys
	moneys = max(moneys, 0)
	var text: String = " " + "%04d" % [moneys]
	bonus_label_count.text = text
	pass
