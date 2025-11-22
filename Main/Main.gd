extends Node
#Autoload script

var original_scene_root: Node

var screens: Array[Screen]
var results: Array[Result]

var web_downloader: WebDownloader
var csv_parser: CSVParser
var save_system: SaveSystem
var music_player: MusicPlayer
var fader: Fader
var bonus_label: BonusLabel

const MONEY_START: int = 100;
var money_current: int = 0
const MONEYS_FROM_REWARD: int = 500

# screens
var screen_data_current: ScreenData
var is_idle_music_already_played: bool = false

# build information file created by bash script
@onready var buld_info = \
(func():
	print("BUILD VERSION: ", preload("uid://pexxt3ja4e2f").new().version)
).call()


func initialize() -> void:	
		
	# set unpausable
	process_mode = Node.PROCESS_MODE_ALWAYS # disable from pause
	
	# original scene root
	var _original_scene_root = get_tree().root.get_children()[-1]
	
	_initialize_main(_original_scene_root, MONEY_START) 
	pass


# initialize at start & reinitialize on scene reload
func _initialize_main(_original_scene_root: Node, _money_start: int) -> void:
	original_scene_root = _original_scene_root
	money_current = _money_start
	
	print("117 with hands")
	print("BUILD VERSION: ", preload("uid://pexxt3ja4e2f").new().version)
	
	# wait until all children was initialized (ready) 
	if original_scene_root.is_node_ready():
		_initialize_main_when_all_childrens_ready()
	else:
		original_scene_root.ready.connect(_initialize_main_when_all_childrens_ready)
	
	
func _initialize_main_when_all_childrens_ready() -> void:
		
	screens = [
		original_scene_root.get_node("%ScreenQuizz"),\
		original_scene_root.get_node("%ScreenGameOver"),\
		original_scene_root.get_node("%ScreenEnd")
	]
	
	for s in screens:
		s.on_screen_complite.connect(_choose_screen)
		pass

	results = [
		original_scene_root.get_node("%ScreenQuizz/%ResultAdd"),\
		original_scene_root.get_node("%ScreenQuizz/%ResultReset"),\
		original_scene_root.get_node("%ScreenQuizz/%ResultNext")
	]
		
	for r in results:
		r.result_opened.connect(_setup_pause)
		r.result_closed.connect(_setup_pause)
	
	web_downloader = original_scene_root.get_node("%WebDownloader")
	web_downloader.initialize()
	csv_parser = original_scene_root.get_node("%CSVParser")
	csv_parser.initialize(web_downloader)
	save_system = original_scene_root.get_node("%SaveSystem")
	save_system.initialize(self, csv_parser)
	music_player = original_scene_root.get_node("%MusicPlayer")
	music_player.initialize(web_downloader)
	
	save_system.data_loaded.connect\
	(func(): #  change "await" to "connect" for web-builds 
		bonus_label = original_scene_root.get_node("%ScreenQuizz/%BonusLabel")
		bonus_label.initialize(money_current)
			
		BridgeController.send_gameready()	
				
		fader = original_scene_root.get_node("%Fader")
		
		is_idle_music_already_played = false
		_choose_screen("fade_from_black")
	)
	
	save_system.load_data()
	#_get_all_purchases()	
		
	pass


# SCREENS-------------------------------------------------------------------------------------------------
func _choose_screen(_fader_method_name: String = "fade_flash") -> void:	
	BridgeController.check_interstitial()

	# check game over
	if(screen_data_current != null && bonus_label.moneys == 0):
		screen_data_current =  ScreenData.new(0, 0, ScreenData.ScreenTypes.GameOver )
		_set_screen()	
		pass
	
	# check game end
	elif(screen_data_current != null && screen_data_current.number == CSVParser.QUESTIONS_COUNT):
		screen_data_current = ScreenData.new(0, 0, ScreenData.ScreenTypes.End)
		_set_screen()
		pass
		
	else:	
		# get new screen data
		if(_fader_method_name == "fade_from_black"):
			screen_data_current = await csv_parser.get_current_row_data()	
			_set_screen()
			
			fader.call_fade_method_from_name("fade_from_black")
			pass

		elif(_fader_method_name == "fade_flash"):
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
	

# -----------------------------------------------------------------------------------------------------------
# on reset_game_button 
func reset_game() -> void:
	print("RESET GAME")
	#Bridge.platform.send_message(Bridge.PlatformMessage.GAMEPLAY_STOPPED)
	save_system.delete_data()
	_setup_pause(false)
	get_tree().call_deferred("reload_current_scene") # reload just current Base scene without Main.gd autoload
	get_tree().node_added.connect(_initialize_main.bind(MONEY_START), CONNECT_ONE_SHOT) # node_added required to _initialize_main() method recieve Node parameter
	pass
 

func _continue_game() -> void:
	get_tree().call_deferred("reload_current_scene") # reload just current Base scene without Main.gd autoload
	get_tree().node_added.connect(_initialize_main.bind(MONEY_START), CONNECT_ONE_SHOT) # node_added required to _initialize_main() method recieve Node parameter	
	pass


# pause all tree except results
func _setup_pause(_is_pause: bool = true) -> void:
	get_tree().paused = _is_pause
	pass
	
