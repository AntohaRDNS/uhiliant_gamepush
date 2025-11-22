extends Node 
class_name WebDownloader

# --------------------------------------------------------------------------------------------------------------------------------------------

@onready var URL_BASE: String
@onready var URL_MAIN_IMAGES: String
@onready var URL_MAIN_VOICES: String 
@onready var URL_CHARACTER_IMAGES: String 
@onready var URL_MUSIC: String

var texture: ImageTexture
var sound: AudioStreamMP3


func initialize() -> void:
	# I production - yandex games urls
	URL_BASE = (func() -> String:
		var url: String = ""
		if(OS.get_name() == "Web"):
			url = JavaScriptBridge.get_interface("window").location.href # https://s3.eponesh.com/games/draft/24945/v42/
			print("URL BASE: " + str(url))
		return url).call()
	
	URL_MAIN_IMAGES = URL_BASE + "resources/main_images/"
	URL_MAIN_VOICES = (func(): return URL_BASE + "resources/main_voices_" + BridgeController.get_language()).call() + "/" # main_voices_ru
	URL_CHARACTER_IMAGES = URL_BASE + "resources/character_images/"
	URL_MUSIC = URL_BASE + "resources/musics/"
	
	# II test - yandex cloud urls 
	#URL_BASE = "https://a-bucket.website.yandexcloud.net/jason_statham/"
	#URL_MAIN_IMAGES = URL_BASE + "images/"
	#URL_MAIN_VOICES = URL_BASE + "voices/"
	#URL_CHARACTER_IMAGES = URL_BASE + "images_character/"
	#URL_MUSIC = URL_BASE + "musics/"

	pass
	

func construct_main_image_url(_number: float) -> String:
	var number_cleaned = _number if (_number - int(_number) > 0) else int(_number) # 3.1: if decimal > 0 => return 3.1      3.0: if decimal = 0 => return 3  if
	var url: String = URL_MAIN_IMAGES + str(number_cleaned) + ".jpg" #pad_decimals(2) -> if float has .0 it been removed
	#print("URL_MAIN_IMAGES: " + str(url))
	return url
	

func construct_character_image_url(_number: float) -> String:
	var number_cleaned = _number if (_number - int(_number) > 0) else int(_number)
	var url: String = URL_CHARACTER_IMAGES + str(number_cleaned) + ".png"
	#print("URL_CHARACTER_IMAGES: " + str(url))
	return url


func construct_main_voice_url(_number: float) -> String:
	var number_cleaned = _number if (_number - int(_number) > 0) else int(_number)
	var url: String = URL_MAIN_VOICES + str(number_cleaned) + ".mp3" #pad_decimals(2) -> if float has .0 it been removed 
	#print("URL_MAIN_VOICES: " + str(url))
	return url
	
	
func construct_music_url(_number: float) -> String:
	var number_cleaned = _number if (_number - int(_number) > 0) else int(_number)
	var url: String = URL_MUSIC + str(number_cleaned) + ".mp3" #pad_decimals(2) -> if float has .0 it been removed 
	#print("URL_MUSIC: " + str(url))
	return url

	
func load_image_jpg(_url: String) -> ImageTexture:

	var http_request: HTTPRequest = HTTPRequest.new()
	
	add_child.call_deferred(http_request)  # call at the end of frame
	await get_tree().create_timer(0.1).timeout
	
	http_request.request_completed.connect(_create_texture_jpg_from_data)
	http_request.request(_url)

	await http_request.request_completed
	
	http_request.request_completed.disconnect(_create_texture_jpg_from_data)
	http_request.queue_free()
	return texture


func _create_texture_jpg_from_data(result, response_code, headers, body:  PackedByteArray):
	if result != HTTPRequest.RESULT_SUCCESS:
		print("Image Load Error")
	else:
		var image = Image.new()
		if(image == null):
			print("IMAGE IS NULL")
			pass
		var error = image.load_jpg_from_buffer(body)
		if error != OK:
			print(error)                      # в консоли браузера возникает ошибка 43 (ERR_PARSE_ERROR) 
			print("Couldn't load the image.") # в консоли браузера возникает данное сообщение 
		else:	
			texture = ImageTexture.create_from_image(image)
	pass
	

func load_image_png(_url: String) -> ImageTexture:
	
	var http_request: HTTPRequest = HTTPRequest.new()
	
	add_child.call_deferred(http_request)  # call at the end of frame
	await get_tree().create_timer(0.1).timeout
	
	http_request.request_completed.connect(_create_texture_png_from_data)
	http_request.request(_url)

	await http_request.request_completed
	
	http_request.request_completed.disconnect(_create_texture_png_from_data)
	http_request.queue_free()
	return texture


func _create_texture_png_from_data(result, response_code, headers, body):
	if result != HTTPRequest.RESULT_SUCCESS || response_code != 200: # when response code 403 (forbidden), result still 0 (ok)
		texture = null
		print("Image Load Error")
	else:
		var image = Image.new()
		if(image == null):
			print("IMAGE IS NULL")
			pass
		var error = image.load_png_from_buffer(body)
		if error != OK:
			print(error)                      # в консоли браузера возникает ошибка 43 (ERR_PARSE_ERROR) 
			print("Couldn't load the image.") # в консоли браузера возникает данное сообщение 
		else:	
			texture = ImageTexture.create_from_image(image)
	pass

var img_url_0: String 
	
# load audio
func load_audio_mp3(_url: String) -> AudioStreamMP3:
	var http_request:HTTPRequest = HTTPRequest.new()
	img_url_0 = _url
	add_child.call_deferred(http_request) # call at the end of frame
	await get_tree().create_timer(0.1).timeout
	
	http_request.request_completed.connect(_create_audio_mp3_from_data)
	http_request.request(_url)

	await http_request.request_completed
	
	http_request.request_completed.disconnect(_create_audio_mp3_from_data)
	http_request.queue_free()
	return sound


func _create_audio_mp3_from_data(result, response_code, headers, body:  PackedByteArray):
	if result != HTTPRequest.RESULT_SUCCESS || response_code != 200:   # when response code 403 (forbidden), result still 0 (ok)
		sound = null
		print("Sound Load Error")
	else:
		sound = AudioStreamMP3.new()
		sound.loop = false
		sound.data = body	
		sound.generate_sample()
	pass
