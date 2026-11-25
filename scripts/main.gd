extends Node
var settings_data = SaveSetting.read_setting()
var START_SCREEN = preload("res://scenes/start_screen.tscn")
var MAIN_SCREEN = preload("res://scenes/main_screen.tscn")
var GAME_MAP_PANEL = preload("res://scenes/game_map_panel.tscn")



func _ready() -> void:
	print("Setting Data: %s", settings_data)
	TranslationServer.set_locale(Global.index_to_language(settings_data["language"]))
	print("Set localization to %s", TranslationServer.get_locale())
	AudioPlayer.play_music.connect(music_play)
	print("Connected play_music signal to music_play function")
	AudioPlayer.play_music.emit(AudioPlayer.MusicState.MAINMENU)
	print("Play MainMenu music")
	set_settings()
	print("Finish setting settings")
	Global.game_start.connect(game_start)
	
	print_debug("Run start screen")
	await run_start_screen()

	print_debug("Run main screen")
	await run_main_screen()
	
	

func run_start_screen():
	var start_screen = START_SCREEN.instantiate()
	add_child(start_screen)
	await start_screen.start_screen_finished
	print_debug("Start screen finished")
	start_screen.queue_free()


func run_main_screen():
	var main_screen = MAIN_SCREEN.instantiate()
	add_child(main_screen)
	await main_screen.main_screen_finished
	main_screen.queue_free()


#func game_start():
	


func set_settings():
	if not settings_data:
		settings_data = SaveSetting.default_setting_data
		print("Empty setting_data, change to default setting")
	$AudioPlayer.set_music_volume(settings_data["music_volume"])
	print("Set music volume to %f", settings_data["music_volume"])
	$AudioPlayer.set_sound_effect_volume(settings_data["sound_effect_volume"])
	print("Set sound effect volume to %f", settings_data["sound_effect_volume"])
	if settings_data["fullscreen"]:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		print("Set window fullscreen")
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		print("Set window windowed")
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
	print("Set resolution to choice %d", settings_data["resolution"])


func game_start():
	var game_map_panel = GAME_MAP_PANEL.instantiate()
	add_child(game_map_panel)


func music_stop():
	for i in $AudioPlayer/MusicPlayer.get_children():
		if i.is_playing():
			i.stop()
			print("Stop music %s", i)
			
			
func music_play(music_state):
	match music_state:
		AudioPlayer.MusicState.MAINMENU:
			music_stop()
			$AudioPlayer/MusicPlayer/MainMenu.play()
			print("Play MainMenu music")
