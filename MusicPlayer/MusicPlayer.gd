extends AudioStreamPlayer
class_name MusicPlayer


var web_downloader: WebDownloader
@onready var audio_stream_playlist: AudioStreamPlaylist = (func init_audio_stream_player() -> AudioStreamPlaylist: \
	return stream as AudioStreamPlaylist).call()

const delay: float = 10.0;
const MUSICS_COUNT: int = 4 #0,1
@onready var music_idxs: Array = (func() -> Array: return range(MUSICS_COUNT)).call()


func initialize(_web_downloader: WebDownloader) -> void:	
	web_downloader = _web_downloader
	
	await get_tree().create_timer(delay).timeout
	volume_db = -15.0
	audio_stream_playlist.loop = true
	music_idxs.shuffle()
	finished.connect(_update_music)
	_update_music()
	pass
	

func _update_music() -> void:
	
	# download next music	
	if !music_idxs.is_empty():
		var idx = music_idxs.pop_front()
		var url: String = web_downloader.construct_music_url(idx + 1)
		var music = await web_downloader.load_audio_mp3(url)
		
		if music != null:
			stream = music
			AudioServer.register_stream_as_sample(music)
			audio_stream_playlist.set_list_stream(idx, music)
						
	# if all music already downloaded play from playlist
	else:
		finished.disconnect(_update_music)
		stream = audio_stream_playlist
	
	play()
	pass
