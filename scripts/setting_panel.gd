extends Control
signal setting_closed
var isSetup = false
var setting_data = SaveSetting.read_setting()


func _ready():
	Global.set_all_font_size(get_node("MarginContainer/AllItems/HBoxContainer/Buttons"), 20)
	Global.set_all_font_size(get_node("MarginContainer/AllItems/SettingPanelTitle"), 28)
	Global.set_all_font_size(get_node("MarginContainer/AllItems/SettingPanelTitle"), 20)
	Global.set_font(get_node("MarginContainer"))
	Global.set_all_text_color(get_node("MarginContainer"), Color.BLACK)	
	print("Set setting font color and size")
	
	set_popup()
	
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


func make_style(png: Texture2D):
	var tex = StyleBoxTexture.new()
	tex.texture = png
	tex.texture_margin_bottom = 8
	tex.texture_margin_left = 8
	tex.texture_margin_right = 8
	tex.texture_margin_top = 8
	return tex


func set_popup():
	var popup = $MarginContainer/AllItems/HBoxContainer/Buttons/LanguageOption.get_popup()
	popup.add_theme_color_override("font_color", Color.BLACK)
	popup.add_theme_color_override("font_hover_color", Color.BLACK)
	popup.add_theme_stylebox_override("panel", make_style(preload("res://assets/Textures/basedot.png")))
	popup.add_theme_icon_override("radio_checked", preload("res://assets/Textures/checked.png"))
	popup.add_theme_icon_override("radio_unchecked", preload("res://assets/Textures/basedot.png"))
	popup = $MarginContainer/AllItems/HBoxContainer/Buttons/ResolutionOption.get_popup()
	popup.add_theme_color_override("font_color", Color.BLACK)
	popup.add_theme_color_override("font_hover_color", Color.BLACK)
	popup.add_theme_stylebox_override("panel", make_style(preload("res://assets/Textures/basedot.png")))
	popup.add_theme_icon_override("radio_checked", preload("res://assets/Textures/checked.png"))
	popup.add_theme_icon_override("radio_unchecked", preload("res://assets/Textures/basedot.png"))


func _on_music_volume_slider_value_changed(value: float) -> void:
	AudioPlayer.set_music_volume($MarginContainer/AllItems/HBoxContainer/Buttons/MusicVolumeSlider.value)


func _on_sound_effects_volume_slider_value_changed(value: float) -> void:
	AudioPlayer.set_sound_effect_volume($MarginContainer/AllItems/HBoxContainer/Buttons/SoundEffectsVolumeSlider.value)


func _on_fullscreen_check_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
