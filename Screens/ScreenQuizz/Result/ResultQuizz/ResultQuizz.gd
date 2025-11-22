extends Result
class_name ResultQuizz

@onready var audio_stream_interactive: AudioStreamInteractive = audio_stream_player.stream as AudioStreamInteractive

@onready var signs: Array[Control] = [%sign_neutral_offset, %sign_good_badl_offset]
@onready var label: RichTextLabel = %RichTextLabel
@onready var label_money: Label = %Label_money
@onready var timer: Timer = %Timer
@onready var nine_patch_rect: NinePatchRect = %NinePatchRect


func initialize_and_show(_answer_data: AnswerData = null, _pause: bool = true) -> void:
	super(_answer_data, _pause)
	
	label.text = _answer_data.answer_result.to_upper()
	
	 #signs
	for s in signs:
		s.visible = false
	
	if(_answer_data.mood == AnswerData.Mood.NEGATIVE):
		signs[1].visible = true
		signs[1].scale.y = -1;
		nine_patch_rect.material.set_shader_parameter("hue_shift", -1);
		audio_stream_player.stream = audio_stream_interactive.get_clip_stream(0)
		audio_stream_player.play()
		pass
		
	elif(_answer_data.mood == AnswerData.Mood.NEUTRAL):
		signs[0].visible = true
		nine_patch_rect.material.set_shader_parameter("hue_shift", 0);
		audio_stream_player.stream = audio_stream_interactive.get_clip_stream(1)
		audio_stream_player.play()
		pass
		
	elif(_answer_data.mood == AnswerData.Mood.POSITIVE):
		signs[1].visible = true
		signs[1].scale.y = 1;
		nine_patch_rect.material.set_shader_parameter("hue_shift", 1);
		audio_stream_player.stream = audio_stream_interactive.get_clip_stream(2)
		audio_stream_player.play()
		pass
		
	
	label_money.text = ("-" if _answer_data.mood < 0 else "+") + str(abs(_answer_data.answer_bonus)) + " $"
	
	# wait 2 sec
	timer.start()
	await timer.timeout
	
	if(!is_hidden):
		#clean text & emit event
		close()
	pass
