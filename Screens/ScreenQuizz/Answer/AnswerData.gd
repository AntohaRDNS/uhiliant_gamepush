class_name AnswerData
extends Object
static var class_name_: String = "AnswerData"

enum Letters\
{
	A,
	B
}

enum Mood\
{
	NEGATIVE = -1,
	POSITIVE = +1
}

var letter: Letters = Letters.A
var answer: String = ""
var answer_bonus: int = 0
var mood: Mood = Mood.POSITIVE


func _init(_letter: Letters, _answer: String = "", _answer_bonus: int = 0) -> void:
	letter = _letter
	answer = _answer
	answer_bonus = _answer_bonus
	
	if answer_bonus < 0:
		mood = Mood.NEGATIVE

	elif answer_bonus > 0:
		mood = Mood.POSITIVE
			
	pass
