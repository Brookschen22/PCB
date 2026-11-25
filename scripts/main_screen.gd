extends Control
signal main_screen_finished
signal game_start_pressed
var SETTING_PANEL = preload("res://scenes/setting_panel.tscn")
var CHARACTER_SELECTION = preload("res://scenes/character_selection.tscn")

func display_main_screen():
	Global.game_state = Global.GameState.MAINMENU
	print("Set game state to MainMenu")
	$AnimationPlayer.play("new_animation")
	print("Main screen animation play")
	


func _ready() -> void:
	$Menu/GameStartButton/GameStartLabel.text = tr("GAME_START_BUTTON")
	$Menu/SettingsButton/SettingsLabel.text = tr("SETTINGS_BUTTON")
	$Menu/ExitGameButton/ExitGameLabel.text = tr("EXIT_GAME_BUTTON")
	print("Translate main screen buttons")
	Global.set_font(get_node("Menu"))
	Global.set_all_text_color(get_node("Menu"), Color.BLACK)
	Global.set_all_font_size(get_node("Menu"), 25)
	print("Set main screen text color and font")
	display_main_screen()
	Global.game_start.connect(start_game)
	

func suspend_main_menu():
	$Background.modulate = Color(0.7, 0.7, 0.7, 1.0)
	$Title.modulate = Color(0.7, 0.7, 0.7, 1.0)
	$Menu.modulate = Color(0.7, 0.7, 0.7, 1.0)
	print("Make background darker")
	for i in $Menu.get_children():
		i.disabled = true
	print("Disable all buttons")


func continue_main_menu():
	$Background.modulate = Color(1.0, 1.0, 1.0, 1.0)
	$Title.modulate = Color(1.0, 1.0, 1.0, 1.0)
	$Menu.modulate = Color(1.0, 1.0, 1.0, 1.0)
	print("Reset background modulate")
	for i in $Menu.get_children():
		i.disabled = false
	print("Enable all buttons")

	
func _on_game_start_button_pressed() -> void:
	print_debug("Game start pressed")
	emit_signal("game_start_pressed")
	var character_selection = CHARACTER_SELECTION.instantiate()
	add_child(character_selection)
	create_tween().tween_property($Background, "modulate:a", 0.0, 0.3)
	create_tween().tween_property($Title, "modulate:a", 0.0, 0.3)
	create_tween().tween_property($Menu, "modulate:a", 0.0, 0.3)
	await character_selection.get_node("Back").pressed
	create_tween().tween_property($Background, "modulate:a", 1.0, 0.3)
	create_tween().tween_property($Title, "modulate:a", 1.0, 0.3)
	create_tween().tween_property($Menu, "modulate:a", 1.0, 0.3)


func _on_settings_button_pressed() -> void:
	print_debug("Setting pressed")
	var setting_panel = SETTING_PANEL.instantiate()
	await suspend_main_menu()
	add_child(setting_panel)
	print_debug("setting panel modulate: %s" % setting_panel.modulate)
	await setting_panel.setting_closed
	setting_panel.queue_free()
	print_debug("Setting closed")
	continue_main_menu()
	

func _on_exit_game_button_pressed() -> void:
	print("Exit game pressed")
	get_tree().quit()


func start_game():
	queue_free()
