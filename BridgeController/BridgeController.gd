extends Node


const AdverstmentState = {
	OPENED = "opened",
	CLOSED = "closed",
}
var adverstment_state

# interstitial
var need_interstitial: bool = false
const DELAY_INTERSTITIAL: float = 60.0

@onready var timer_interstitial: Timer = (func _create_timer() -> Timer: 
	var t = Timer.new()
	t.wait_time = DELAY_INTERSTITIAL
	t.name = "timer_interstitial"
	add_child(t) # 1st add timer to tree 2nd start timer 
	t.start()
	t.one_shot = true
	t.autostart = false
	t.timeout.connect(func(): 
		need_interstitial = true
		print("NEED!")
	)
	return t).call()


func _ready() -> void:
	if(GP.is_inited):
		_ready_after_gp()
	else:
		GP.inited.connect(_ready_after_gp)
	
	send_gameready()
	pass


func _ready_after_gp(success: bool = false) -> void:
	
	#if !success:
		#return
	
	show_sticky()
	init_language()
	
	#set unpausable
	GP.process_mode = Node.PROCESS_MODE_ALWAYS #set unpausable
	
	GP.Ads.fullscreen_start.connect(_on_fullscreen_start)
	GP.Ads.fullscreen_close.connect(_on_fullscreen_close)
		
	GP.Ads.rewarded_start.connect(_on_rewarded_start)
	GP.Ads.rewarded_reward.connect(_on_rewarded_reward)
	GP.Ads.rewarded_close.connect(_on_rewarded_close)
	
	GP.Sounds.mute.connect(_on_mute)
	GP.Sounds.unmute.connect(_on_unmute)
	GP.Sounds.mute_sfx.connect(_on_mute_sfx)
	GP.Sounds.unmute_sfx.connect(_on_unmute_sfx)
	GP.Sounds.mute_music.connect(_on_mute_music)
	GP.Sounds.unmute_music.connect(_on_unmute_music)
	
	GP.Game.paused.connect(_on_paused)
	GP.Game.resumed.connect(_on_resumed)
	
	Main.initialize()
	pass


func send_gameready() -> void:
	need_interstitial = false
	pass
	

func _on_paused() -> void:
	Main._setup_pause(true)
	GP.Game.gameplay_stop() # POKIGames, CrazyGames
	pass
	
	
func _on_resumed() -> void:
	Main._setup_pause(false)
	#GP.Sounds.set_unmute()
	#if(BridgeController.adverstment_state == AdverstmentState.OPENED):
		#return
	GP.Game.gameplay_start()
	pass

# LANGUAGE ---------------------------------------------------------------------------------------------
var language: String = ""

func init_language() -> void:
	if(OS.get_name() == "Web"):
		language = GP.Language.current()
		print_debug("LOCALE FROM API: ", language)
		language = get_safe_locale(language)
		print_debug("SAFE LOCALE: ", language)
	elif(OS.has_feature("editor")):
		language = TranslationServer.get_locale()
	# set english for all unsuported loacals
	# ProjectSettings > internationalization > locale > fallback = en
	TranslationServer.set_locale(language)
	print_debug("CURRENT FINAL LOCAL IS: ", TranslationServer.get_locale())
	pass
	
	
# if translation not exist use default locale 
func get_safe_locale(_locale_code: String) -> String:
	var has_translations = false
	for translation in TranslationServer.get_loaded_locales():
		if translation == _locale_code:
			has_translations = true
			break
	if has_translations:
		return _locale_code
	else:
		return "en"
	

func get_language() -> String:
	return language
	pass


# ADVERSTMENTS ----------------------------------------------------------------------------------------------
# STICKY ----------------------------------------
func show_sticky() -> void:
	GP.Ads.show_sticky()
	pass


func refresh_sticky() -> void:
	GP.Ads.refresh_sticky()
	pass
	

func close_sticky() -> void:
	GP.Ads.close_sticky()
	pass


# INTERSTITIAL ----------------------------------
# befor screen load
func check_interstitial() -> void:
	if(need_interstitial):
		need_interstitial = false
		_show_interstitial()
		pass
	pass


# show if needed
func _show_interstitial() -> void:
	GP.Ads.show_fullscreen()
	pass


func _on_fullscreen_start() -> void:
	adverstment_state = AdverstmentState.OPENED
	# Main._set_sound(false)
	timer_interstitial.stop()
	pass


func _on_fullscreen_close(success: bool) -> void:	
	adverstment_state = AdverstmentState.CLOSED
	timer_interstitial.start()
	pass


# REWARDED ----------------------------------
func _on_rewarded_start() -> void:
	adverstment_state  = AdverstmentState.OPENED
	timer_interstitial.stop()		
	pass 
	
	
func _on_rewarded_reward() -> void:
	adverstment_state  = AdverstmentState.CLOSED
	_get_reward()
	pass
	
	
func _on_rewarded_close(success: bool) -> void:
	adverstment_state  = AdverstmentState.CLOSED
	timer_interstitial.start()
	pass
	

# on watch_add_button
func show_reward() -> void:
	print("SHOW REWARD!")
	GP.Ads.show_rewarded_video()
	pass 


# get moneys after show reward
func _get_reward() -> void:
	Main._continue_game()
	Main.bonus_label.add_money(Main.MONEYS_FROM_REWARD)
	pass


# SOUNDS ------------------------------------
func mute() -> void:
	GP.Sounds.set_mute()
	pass
	
func unmute() -> void:
	GP.Sounds.set_unmute()
	pass

func _on_mute() -> void:
	set_sound(0, false)
	pass


func _on_unmute() -> void:
	set_sound(0, true)
	pass
	
	
func _on_mute_sfx() -> void:
	set_sound(1, false)
	pass


func _on_unmute_sfx() -> void:
	set_sound(1, true)
	pass
	

func _on_mute_music() -> void:
	set_sound(2, false)
	pass


func _on_unmute_music() -> void:
	set_sound(2, true)
	pass
	
	
# by GP sound signal
func set_sound(_buss_idx: int = 0, _is_sound_enabled: bool = true) -> void:
	var volume = 0.0 if _is_sound_enabled else -80.0
	AudioServer.set_bus_volume_db(_buss_idx, volume)          
	pass


# on toggle_sound_button
func toggle_sound() -> void:
	if(!GP.Sounds.is_muted()):
		mute()
	else:
		unmute()
	pass


# PURCHASES ------------------------------------
## get all complited purchases
#func _get_all_purchases():
	#print("get_purchases")
	#Bridge.payments.get_purchases(_on_get_all_purchases_completed)
#
	
#func _on_get_all_purchases_completed(success, purchases):
	#print("on_get_purchases_complite")
	#print(success)
	#
	#if !success:
		#return
		#
	#for purchase in purchases:
		#print("ID: " + str(purchase.id))
		#if (purchase.id == "disable_ads"):
			#_disable_ads()
	#pass
		#
		
## get new purchase
#func purchase():
	#print("open new purchase window ")
	#Bridge.payments.purchase("disable_ads", _on_purchase_completed)
	#pass
	#
	
#func _on_purchase_completed(success, purchase):
	#print("complite new purchase ")
	#print(success)
	#print(purchase)
	#_consume_purchase()	
	#pass
#

## use purchase
#func _consume_purchase():
	#print("use purchase")
	#_disable_ads()
	#Bridge.payments.consume_purchase("disable_ads", _disable_ads)
	#pass
	#
	
#func _disable_ads():
	#print("disable adds")
	## set purchase used
	## disconnect timer_interstitial.timeout from any methods 
	#for c in timer_interstitial.timeout.get_connections():
		#print(c)
		#timer_interstitial.timeout.disconnect(c.callable)
	#print("ADS DISABLED!!!")
	#pass
	
