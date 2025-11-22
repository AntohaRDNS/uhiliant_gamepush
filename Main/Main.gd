extends Node
#Autoload script

const AdverstmentState = {
	OPENED = "opened",
	CLOSED = "closed",
}

var adverstment_state

var original_scene_root: Node

var screens: Array[Screen]
var results: Array[Result]

var csv_parser: CSVParser
var save_system: SaveSystem
var fader: Fader
var bonus_label: BonusLabel

const MONEY_START: int = 100;
var money_current: int = 0
const MONEYS_FROM_REWARD: int = 500

# screens
var screen_data_current: ScreenData
var is_idle_music_already_played: bool = false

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
	
# translation
var language: String = ""


func _ready() -> void:	
	_set_translation()
	# disable pause on AutoLoad
	process_mode = Node.PROCESS_MODE_ALWAYS
	# original scene root
	var _original_scene_root = get_tree().root.get_children()[-1]
	
	Bridge.process_mode = Node.PROCESS_MODE_ALWAYS
	Bridge.advertisement.interstitial_state_changed.connect(_on_interstitial_state_changed)
	Bridge.advertisement.set_minimum_delay_between_interstitial(DELAY_INTERSTITIAL)
	Bridge.advertisement.rewarded_state_changed.connect(_on_rewarded_state_changed)
	Bridge.game.visibility_state_changed.connect(_on_visiblity_state_changed)
	
	_initialize_main(_original_scene_root, MONEY_START) 
	pass


# initialize at start & reinitialize on scene reload
func _initialize_main(_original_scene_root: Node, _money_start: int, _is_go_back_to_n_turns: bool = false) -> void:
	
	original_scene_root = _original_scene_root
	await original_scene_root.ready # wait until all children was initialized (ready)
	money_current = _money_start
	
	screens = [
		original_scene_root.get_node("%ScreenStart"),\
		original_scene_root.get_node("%ScreenEnd"),\
		original_scene_root.get_node("%ScreenGameOver"),\
		original_scene_root.get_node("%ScreenInfo"),\
		original_scene_root.get_node("%ScreenInfoButton"),\
		original_scene_root.get_node("%ScreenQuizz")
	]
	
	for s in screens:
		s.on_screen_complite.connect(_choose_screen)
		pass

	results = [
		original_scene_root.get_node("%ScreenQuizz/%ResultQuizz"),\
		original_scene_root.get_node("%ScreenQuizz/%ResultAdd"),\
		original_scene_root.get_node("%ScreenQuizz/%ResultReset")
	]
		
	for r in results:
		r.result_opened.connect(_setup_pause)
		r.result_closed.connect(_setup_pause)
	
	csv_parser = original_scene_root.get_node("%CSVParser")
	
	save_system = original_scene_root.get_node("%SaveSystem")
	save_system.initialize_save_system(self, csv_parser)
	
	save_system.data_loaded.connect(func(): #  change "await" to "connect" for web-builds 
		#print("MONEY CURRENT FROM MAIN : " + str(money_current))
		
		bonus_label = original_scene_root.get_node("%ScreenQuizz/%BonusLabel")
		bonus_label.initialize(money_current)
			
		Bridge.platform.send_message(Bridge.PlatformMessage.GAME_READY)
		need_interstitial = false
		_show_interstitial()
		
		fader = original_scene_root.get_node("%Fader")
		
		is_idle_music_already_played = false
		_choose_screen("fade_from_black")
	)
	
	save_system.load_data(_is_go_back_to_n_turns)
		
	pass


# SCREENS-------------------------------------------------------------------------------------------------
func _choose_screen(_fader_method_name: String = "fade_flash") -> void:	
	_check_interstitial()

	# check game over
	if(screen_data_current != null && bonus_label.moneys == 0):
		screen_data_current =  ScreenData.new(ScreenData.ScreenTypes.GameOver)
		_set_screen()	
		pass
			
	else:	
		# get new screen data
		if(_fader_method_name == "fade_from_black"):
			screen_data_current = await csv_parser.get_current_row_data()	
			_set_screen()
			
			fader.call_fade_method_from_name("fade_from_black")
			pass

		if(_fader_method_name == "fade_flash"):
			fader.call_fade_method_from_name("fade_to_black")
			
			await fader.on_full_faded
			screen_data_current = await csv_parser.get_current_row_data()
			_set_screen()
		
			fader.call_fade_method_from_name("fade_from_black")
			pass
	
	csv_parser.increase_row_current_idx()  
	pass


func _set_screen() -> void:
	_disable_all_screens()

	# if question save money data of current turn
	if(screen_data_current != null && screen_data_current.screen_type == ScreenData.ScreenTypes.Quizz):
		save_system.save_data(csv_parser.csv_row_idx_current, bonus_label.moneys) # csv_row_idx_current increase by 1 after get_current_row_data()
		pass
		
	screens[screen_data_current.screen_type].initialize_screen(screen_data_current)
	pass
	

func _disable_all_screens() -> void:
	for s in screens:
		s.disable_screen()
	get_tree().call_group("screen_listener", "clean_text")	
	pass


# TRANSLATION -----------------------------------------------------------------------------------------------
func _set_translation() -> void:
	if(OS.get_name() == "Web"):
		language = JavaScriptBridge.get_interface("bridge").platform.language
	elif(OS.has_feature("editor")):
		language = TranslationServer.get_locale()
	TranslationServer.set_locale(language)
	pass


# ADVERSTMENTS ----------------------------------------------------------------------------------------------
# INTERSTITIAL ----------------------------------
func _on_interstitial_state_changed(args) -> void:
	if(args == Bridge.InterstitialState.OPENED):
		adverstment_state = AdverstmentState.OPENED
		_set_sound(false)
		timer_interstitial.stop()
		pass
	elif(args == Bridge.InterstitialState.CLOSED or Bridge.InterstitialState.FAILED):
		adverstment_state = AdverstmentState.CLOSED
		_set_sound(true)
		timer_interstitial.start()
	pass
	
	
# befor screen load
func _check_interstitial() -> void:
	if(need_interstitial):
		need_interstitial = false
		_show_interstitial()
		pass
	pass


# show if needed
func _show_interstitial() -> void:
	print("SHOOW!")
	Bridge.advertisement.show_interstitial()
	pass


# REWARDED ----------------------------------
func _on_rewarded_state_changed(args) -> void:
	if(args == Bridge.RewardedState.OPENED):
		adverstment_state  = AdverstmentState.OPENED
		_set_sound(false)
		timer_interstitial.stop()		
	elif(args == Bridge.RewardedState.REWARDED):
		adverstment_state  = AdverstmentState.CLOSED
		_get_reward()
	elif(args == Bridge.RewardedState.CLOSED or Bridge.RewardedState.FAILED):
		adverstment_state  = AdverstmentState.CLOSED
		_set_sound(true)
		timer_interstitial.start()
	pass
	

# on watch_add_button
func show_reward() -> void:
	_setup_pause(true)
	Bridge.advertisement.show_rewarded()
	pass 


# get moneys after show reward
func _get_reward() -> void:		
	_setup_pause(false)
	bonus_label.add_money(MONEYS_FROM_REWARD)
	pass


# -----------------------------------------------------------------------------------------------------------
# on reset_game_button 
func reset_game() -> void:
	print("RESET GAME")
	save_system.delete_data()
	_setup_pause(false)
	get_tree().call_deferred("reload_current_scene") # reload just current Base scene without Main.gd autoload
	get_tree().node_added.connect(_initialize_main.bind(MONEY_START, false), CONNECT_ONE_SHOT) # node_added required to _initialize_main() method recieve Node parameter
	pass
	

# on end_game button
func end_game() -> void:
	save_system.delete_data()
	_setup_pause(false)
	get_tree().call_deferred("reload_current_scene") # reload just current Base scene without Main.gd autoload
	get_tree().node_added.connect(_initialize_main.bind(bonus_label.moneys, false), CONNECT_ONE_SHOT) # node_added required to _initialize_main() method recieve Node parameter
	pass


# on continue_game_button 
func continue_game() -> void:
	Bridge.advertisement.rewarded_state_changed.connect( continue_game_2)
	show_reward()
	pass
 

func continue_game_2(args) -> void:
	if args == Bridge.RewardedState.REWARDED:
		_setup_pause(false)
		get_tree().call_deferred("reload_current_scene") # reload just current Base scene without Main.gd autoload
		get_tree().node_added.connect(_initialize_main.bind(MONEY_START, true), CONNECT_ONE_SHOT) # node_added required to _initialize_main() method recieve Node parameter
	
		Bridge.advertisement.rewarded_state_changed.disconnect( continue_game_2)
		pass
	pass


# pause all tree except results
func _setup_pause(_is_pause: bool = true) -> void:
	get_tree().paused = _is_pause
	pass
	
	
func _on_visiblity_state_changed(args):
	if(args == Bridge.VisibilityState.VISIBLE):
		if(adverstment_state == AdverstmentState.OPENED):
			return
		_set_sound(true)
		pass
	if(args == Bridge.VisibilityState.HIDDEN):
		_set_sound(false)
		pass
	pass


# by visiblity change signal
func _set_sound(_is_sounde_enabled: bool = true) -> void:
	if(_is_sounde_enabled):
		AudioServer.set_bus_volume_db(0, 0)          # on
	else:
		AudioServer.set_bus_volume_db(0, -80.0)      # off
	pass


# on toggle_sound_button
func toggle_sound() -> void:
	if(AudioServer.get_bus_volume_db(0) >= 0):
		AudioServer.set_bus_volume_db(0, -80.0)      # off
	else:
		AudioServer.set_bus_volume_db(0, 0)          # on
	pass
