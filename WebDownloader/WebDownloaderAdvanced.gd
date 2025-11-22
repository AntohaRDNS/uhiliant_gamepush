extends Node 
class_name WebDownloaderAdvanced

@onready var http_request: HTTPRequest = %HTTPRequest
var texture: ImageTexture 
var sound: AudioStreamMP3

@onready var URL_BASE_AUDIOS: String = "https://a-bucket.website.yandexcloud.net/uhiliant/%s/audios/" % Main.language
const URL_BASE_IMAGES: String = "https://a-bucket.website.yandexcloud.net/uhiliant/images/"
#const LOAD_TRY_COUNT: int = 3

func _ready() -> void:
	pass


func load_texture(_number: float) -> ImageTexture:
	var number_cleaned = _number if (_number - int(_number) > 0) else int(_number) # 3.1: if decimal > 0 => return 3.1      3.0: if decimal = 0 => return 3  if
	var url: String = URL_BASE_IMAGES + str(number_cleaned) + ".jpg" #pad_decimals(2) -> if float has .0 it been removed
	http_request.request_completed.connect(self._create_img_from_data)
	http_request.request(url)
	
	await http_request.request_completed
	
	http_request.request_completed.disconnect(self._create_img_from_data)

	return texture
	

# load speech
func load_audio(_number: float) -> AudioStreamMP3:
	var number_cleaned = _number if (_number - int(_number) > 0) else int(_number) # 3.1: if decimal > 0 => return 3.1      3.0: if decimal = 0 => return 3  if
	var url: String = URL_BASE_AUDIOS + str(number_cleaned) + ".mp3" #pad_decimals(2) -> if float has .0 it been removed
	http_request.request_completed.connect(self._create_sound_from_data)
	http_request.request(url)

	await http_request.request_completed
	
	http_request.request_completed.disconnect(self._create_sound_from_data)
	return sound

	
func _create_img_from_data(result, response_code, headers, body:  PackedByteArray):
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


func _create_sound_from_data(result, response_code, headers, body:  PackedByteArray):
	if result != HTTPRequest.RESULT_SUCCESS:
		print("Sound Load Error")
	else:
		sound = AudioStreamMP3.new()
		sound.loop = false
		sound.data = body	
		sound.generate_sample()
	pass
