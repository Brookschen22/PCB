extends Control

signal game_start_pressed
var isSetup = false

func _ready() -> void:
	display_main_screen()

func display_main_screen():
	if not isSetup:
		setup()
	if $StartScreen:
		$StartScreen.display()
		await $StartScreen.start_screen_finished
	Global.game_state = Global.GameState.MAINMENU
	$AnimationPlayer.play("new_animation")

func setup():
	isSetup = true
	$SettingPanel.hide()
	$Menu/GameStartButton/GameStartLabel.text = tr("GAME_START_BUTTON")
	$Menu/SettingsButton/SettingsLabel.text = tr("SETTINGS_BUTTON")
	$Menu/ExitGameButton/ExitGameLabel.text = tr("EXIT_GAME_BUTTON")
	Global.set_font(get_node("Menu"))
	Global.set_all_text_color(get_node("Menu"), Color.BLACK)
	Global.set_all_font_size(get_node("Menu"), 25)

func suspend_main_menu():
	$Background.modulate = Color(0.7, 0.7, 0.7)
	$Menu.modulate = Color(0.7, 0.7, 0.7)
	$Title.modulate = Color(0.7, 0.7, 0.7)
	for i in $Menu.get_children():
		i.disabled = true
	await $SettingPanel.setting_closed
	$Background.modulate = Color(1.0, 1.0, 1.0)
	$Menu.modulate = Color(1.0, 1.0, 1.0)
	$Title.modulate = Color(1.0, 1.0, 1.0)
	for i in $Menu.get_children():
		i.disabled = false
	return
	
func _on_game_start_button_pressed() -> void:
	emit_signal("game_start_pressed")

func _on_settings_button_pressed() -> void:
	suspend_main_menu()
	$SettingPanel.display_settings()
	$SettingPanel.visible = true

func _on_exit_game_button_pressed() -> void:
	$SettingPanel.save()
	get_tree().quit()
