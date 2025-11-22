class_name CoinsInstancer
extends Control


signal on_coins_runned

@export var coin_scene: PackedScene
@onready var target_good_final: Control = Main.original_scene_root.get_node("%ScreenQuizz/%BonusLabel/%target_good_final")
@onready var target_bad_final: Control = Main.original_scene_root.get_node("%ScreenQuizz/%BonusLabel/%target_bad_final")

var coins: Array[Coin]
var _last_index: int = -1
const POOL_SIZE = 100

var target_start: Control
var target_final: Control
const fly_duration_init: float = 2.0
@onready var fly_duration: float = fly_duration_init

@onready var timer: Timer = Timer.new()
var delay_init: float = 2.0 
var delay_current


func _ready() -> void:
	initialize()
	pass


func initialize() -> void:
	add_child(timer)
	
	# preinstantiate coins
	for c in POOL_SIZE:
		var coin: Coin = coin_scene.instantiate()
		coin.name = "coin_" + str(c)
		add_child(coin)
		coin.initialize()
		coins.append(coin)
		pass
	pass
	

func run_coins(_target_start: Control, _coins_count: int, _coins_sign: int) -> void:
		
	if(_coins_sign > 0): # coins runs from answer to label
		target_start = _target_start 
		target_final = target_good_final
		delay_current = delay_init
		fly_duration = fly_duration_init
	else:                      # coins runs from label to empty space
		target_start = target_good_final
		target_final = target_bad_final	
		delay_current = 0
		fly_duration = fly_duration_init / 2.0
			 
	for i in range(0, abs(_coins_count)):
		var coin: Coin = get_coin()
		# "True" if condition else "False"
		coin.run_coin(target_start, target_final, fly_duration, _coins_sign)
		timer.start(randf_range(0.1, 0.25))
		await timer.timeout
	pass
	
	timer.start(delay_current) # wait last coin
	await timer.timeout
	
	on_coins_runned.emit()
	pass 


func get_coin() -> Coin:
	_last_index = wrapi(_last_index + 1, 0, POOL_SIZE)  
	return coins[_last_index]
	
