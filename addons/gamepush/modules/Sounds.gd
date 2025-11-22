extends Node


var window:JavaScriptObject
var gp:JavaScriptObject
var sounds:JavaScriptObject

signal after_ready

# mute/unmute all sounds
signal mute() 
signal unmute()

# mute/unmute sfx
signal mute_sfx() 
signal unmute_sfx()

# mute/unmute music
signal mute_music() 
signal unmute_music()

var _callback_mute = JavaScriptBridge.create_callback(_mute)
var _callback_unmute = JavaScriptBridge.create_callback(_unmute)
var _callback_mute_sfx = JavaScriptBridge.create_callback(_mute_sfx)
var _callback_unmute_sfx = JavaScriptBridge.create_callback(_unmute_sfx)
var _callback_mute_music = JavaScriptBridge.create_callback(_mute_music)
var _callback_unmute_music = JavaScriptBridge.create_callback(_unmute_music)

func _mute(args):
	mute.emit()
	print_debug("SOUNDS._mute()")

func _unmute(args): 
	unmute.emit()
	print_debug("SOUNDS._unmute()")
	
func _mute_sfx(args): mute_sfx.emit()
func _unmute_sfx(args): unmute_sfx.emit()
func _mute_music(args): mute_music.emit()
func _unmute_music(args): unmute_music.emit()


func _ready():
	if OS.get_name() == "Web":
		window = JavaScriptBridge.get_interface("window")
		gp = GP.gp
		while not gp:
			gp = GP.gp
			await get_tree().create_timer(0.01).timeout
		sounds = gp.sounds
		
		sounds.on('mute', _callback_mute)
		sounds.on('unmute', _callback_unmute)
		sounds.on('mute:sfx', _callback_mute_sfx)
		sounds.on('unmute:sfx', _callback_unmute_sfx)
		sounds.on('mute:music', _callback_mute_music)
		sounds.on('unmute:music', _callback_unmute_music)
		
	after_ready.emit()


func is_muted() -> bool:
	if OS.get_name() == "Web":
		return sounds.isMuted
	push_warning("Not Web")
	return false
	
	
func is_sfx_muted() -> bool:
	if OS.get_name() == "Web":
		return sounds.isSFXMuted
	push_warning("Not Web")
	return false
	

func is_music_muted() -> bool:
	if OS.get_name() == "Web":
		return sounds.isMusicMuted
	push_warning("Not Web")
	return false


func set_mute() -> void:
	if OS.get_name() == "Web":
		sounds.mute()
		return
	push_warning("Not Web")
	pass
	
func set_unmute() -> void:
	if OS.get_name() == "Web":
		sounds.unmute()
		return
	push_warning("Not Web")
	pass
	

func set_mute_sfx() -> void:
	if OS.get_name() == "Web":
		sounds.muteSFX()
		return
	push_warning("Not Web")
	pass
	
	
func set_unmute_sfx() -> void:
	if OS.get_name() == "Web":
		sounds.unmuteSFX()
		return
	push_warning("Not Web")
	pass
	
	
func set_mute_music() -> void:
	if OS.get_name() == "Web":
		sounds.muteMusic()
		return
	push_warning("Not Web")
	pass
	
	
func set_unmute_music() -> void:
	if OS.get_name() == "Web":
		sounds.unmuteMusic()
		return
	push_warning("Not Web")
	pass
