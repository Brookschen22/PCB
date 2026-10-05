extends Control

signal game_start_pressed
var isSetup = false

#func _ready() -> void:
	#display_main_screen()

func display_main_screen():
	print("Start displaying main screen")
	if not isSetup:
		print("Begin main screen setup")
		setup()
	if $StartScreen:
		$StartScreen.display()
		await $StartScreen.start_screen_finished
	Global.game_state = Global.GameState.MAINMENU
	print("Set game state to MainMenu")
	$AnimationPlayer.play("new_animation")
	print("Main screen animation play")

func setup():
	isSetup = true
	$SettingPanel.hide()
	print("Hide setting panel")
	$Menu/GameStartButton/GameStartLabel.text = tr("GAME_START_BUTTON")
	$Menu/SettingsButton/SettingsLabel.text = tr("SETTINGS_BUTTON")
	$Menu/ExitGameButton/ExitGameLabel.text = tr("EXIT_GAME_BUTTON")
	print("Translate main screen buttons")
	Global.set_font(get_node("Menu"))
	Global.set_all_text_color(get_node("Menu"), Color.BLACK)
	Global.set_all_font_size(get_node("Menu"), 25)
	print("Set main screen text color and font")

func suspend_main_menu():
	$Background.modulate = Color(0.7, 0.7, 0.7)
	$Menu.modulate = Color(0.7, 0.7, 0.7)
	$Title.modulate = Color(0.7, 0.7, 0.7)
	print("Make background darker")
	for i in $Menu.get_children():
		i.disabled = true
	print("Disable all buttons")
	await $SettingPanel.setting_closed
	$Background.modulate = Color(1.0, 1.0, 1.0)
	$Menu.modulate = Color(1.0, 1.0, 1.0)
	$Title.modulate = Color(1.0, 1.0, 1.0)
	print("Reset background modulate")
	for i in $Menu.get_children():
		i.disabled = false
	print("Enable all buttons")
	return
	
func _on_game_start_button_pressed() -> void:
	print("Game start pressed")
	emit_signal("game_start_pressed")

func _on_settings_button_pressed() -> void:
	print("Setting pressed")
	suspend_main_menu()
	$SettingPanel.display_settings()
	$SettingPanel.visible = true

func _on_exit_game_button_pressed() -> void:
	print("Exit game pressed")
	get_tree().quit()
