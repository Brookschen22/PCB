extends Node
var settings_data = SaveSetting.read_setting()

func _ready() -> void:
	AudioPlayer.play_music.connect(music_play)
	AudioPlayer.play_music.emit(AudioPlayer.MusicState.MAINMENU)
	$GUI/MainScreen.display_main_screen()

func set_settings():
	$AudioPlayer.set_music_volume(settings_data["music_volume"])
	$AudioPlayer.set_sound_effect_volume(settings_data["sound_effect_volume"])
	TranslationServer.set_locale(Global.index_to_language(settings_data["language"]))
	if settings_data["fullscreen"]:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	match settings_data["resolution"]:
		0:
			DisplayServer.window_set_size(Vector2(1280,720))
		1:
			DisplayServer.window_set_size(Vector2(1600,900))
		2:
			DisplayServer.window_set_size(Vector2(1920,1080))
		3:
			DisplayServer.window_set_size(Vector2(2560,1440))
		4:
			DisplayServer.window_set_size(Vector2(3840,2160))

func music_stop():
	for i in $AudioPlayer/MusicPlayer.get_children():
		if i.is_playing():
			i.stop()
			
func music_play(music_state):
	match music_state:
		AudioPlayer.MusicState.MAINMENU:
			music_stop()
			$AudioPlayer/MusicPlayer/MainMenu.play()
