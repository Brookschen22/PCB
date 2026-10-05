extends Control
signal setting_closed
var isSetup = false
var setting_data = SaveSetting.read_setting()

#func _ready() -> void:
	#setting_data = SaveSetting.default_setting_data
	#TranslationServer.set_locale("zh_s")
	#display_settings()

func display_settings():
	if not isSetup:
		print("Setup setting panel")
		setup()

func setup():
	isSetup = true
	$MarginContainer/AllItems/SettingPanelTitle.text = tr("SETTING_PANEL_TITLE")
	$MarginContainer/AllItems/HBoxContainer/Buttons/MusicVolumeLabel.text = tr("MUSIC_VOLUME_LABEL")
	$MarginContainer/AllItems/HBoxContainer/Buttons/SoundEffectsVolumeLabel.text = tr("SOUND_EFFECTS_VOLUME_LABEL")
	$MarginContainer/AllItems/HBoxContainer/Buttons/LanguageLabel.text = tr("LANGUAGE_LABEL")
	$MarginContainer/AllItems/HBoxContainer/Buttons/LanguageOption.add_item(tr("LANGUAGE_ENGLISH"))
	$MarginContainer/AllItems/HBoxContainer/Buttons/LanguageOption.add_item(tr("LANGUAGE_CHINESE"))
	$MarginContainer/AllItems/HBoxContainer/Buttons/FullscreenLabel.text = tr("FULLSCREEN_LABEL")
	$MarginContainer/AllItems/HBoxContainer/Buttons/ResolutionLabel.text = tr("RESOLUTION_LABEL")
	$MarginContainer/AllItems/Notice.text = tr("SETTING_NOTICE")
	print("Translate setting text")
	Global.set_all_font_size(get_node("MarginContainer/AllItems/HBoxContainer/Buttons"), 20)
	Global.set_all_font_size(get_node("MarginContainer/AllItems/SettingPanelTitle"), 28)
	Global.set_all_font_size(get_node("MarginContainer/AllItems/SettingPanelTitle"), 20)
	Global.set_font(get_node("MarginContainer"))
	Global.set_all_text_color(get_node("MarginContainer"), Color.BLACK)
	print("Set setting font color and size")
	if not setting_data:
		print("Setting data is empty, read default data")
		setting_data = SaveSetting.default_setting_data
	$MarginContainer/AllItems/HBoxContainer/Buttons/MusicVolumeSlider.value = setting_data["music_volume"]
	$MarginContainer/AllItems/HBoxContainer/Buttons/SoundEffectsVolumeSlider.value = setting_data["sound_effect_volume"]
	$MarginContainer/AllItems/HBoxContainer/Buttons/LanguageOption.selected = setting_data["language"]
	$MarginContainer/AllItems/HBoxContainer/Buttons/FullscreenCheck.button_pressed = setting_data["fullscreen"]
	$MarginContainer/AllItems/HBoxContainer/Buttons/ResolutionOption.selected = setting_data["resolution"]

func _on_back_button_pressed() -> void:
	print("Exit Setting panel")
	save()
	emit_signal("setting_closed")
	hide()
	

func save():
	SaveSetting.save_setting($MarginContainer/AllItems/HBoxContainer/Buttons/MusicVolumeSlider.value,
		$MarginContainer/AllItems/HBoxContainer/Buttons/SoundEffectsVolumeSlider.value,
		$MarginContainer/AllItems/HBoxContainer/Buttons/LanguageOption.get_selected_id(),
		$MarginContainer/AllItems/HBoxContainer/Buttons/FullscreenCheck.button_pressed,
		$MarginContainer/AllItems/HBoxContainer/Buttons/ResolutionOption.get_selected_id())


func _on_music_volume_slider_value_changed(value: float) -> void:
	AudioPlayer.set_music_volume($MarginContainer/AllItems/HBoxContainer/Buttons/MusicVolumeSlider.value)


func _on_sound_effects_volume_slider_value_changed(value: float) -> void:
	AudioPlayer.set_sound_effect_volume($MarginContainer/AllItems/HBoxContainer/Buttons/SoundEffectsVolumeSlider.value)


func _on_fullscreen_check_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
