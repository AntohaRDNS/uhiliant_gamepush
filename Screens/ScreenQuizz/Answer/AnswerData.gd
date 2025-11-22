class_name AnswerData
extends Object
static var class_name_: String = "AnswerData"

enum Letters\
{
	A,
	B,
	C,
	D
}

enum Mood\
{
	NEGATIVE = -1,
	NEUTRAL = 0,
	POSITIVE = +1
}

var letter: Letters = Letters.A
var answer: String = ""
var answer_bonus: int = 0
var answer_result: String = ""
var mood: Mood = Mood.NEUTRAL


func _init(_letter: Letters, _answer: String = "", _answer_bonus: int = 0, _answer_result = "") -> void:
	letter = _letter
	answer = _answer
	answer_bonus = _answer_bonus
	answer_result = _answer_result
	
	if answer_bonus < 0:
		mood = Mood.NEGATIVE
	elif answer_bonus < 50:
		mood = Mood.NEUTRAL
	elif answer_bonus > 50:
		mood = Mood.POSITIVE
			
	pass
