extends Node
var default_setting_data = {"music_volume": 100,
		"sound_effect_volume": 100,
		"language": 0,
		"fullscreen": 0,
		"resolution": 0}

const SAVE_PATH = "res://save/settings.json"

func save_setting(music_volume, sound_effect_volume, language, fullscreen, resolution):
	var data = {"music_volume": music_volume,
		"sound_effect_volume": sound_effect_volume,
		"language": language,
		"fullscreen": fullscreen,
		"resolution": resolution}
	print("Save setting data: %s", data)
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_string(JSON.stringify(data))
	print("Finish writing data")

func read_setting():
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var data = JSON.parse_string(file.get_as_text())
	print("Get setting data: %s", data)
	return data
