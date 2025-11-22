extends Result

func close() -> void:
	# close whithout animations
	result_closed.emit(false)
	
	is_hidden = true
	# hide plate
	
	timer.start()
	await timer.timeout
	
	animation_player.stop() # stop loop animation
	animation_player.play("hidden")
	
	pass
