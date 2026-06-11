extends Control
signal start_screen_finished
var isSetup = false

#func _ready() -> void:
	#DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	#print(DisplayServer.window_get_mode())
	#display()

func display():
	if not isSetup:
		setup()
	Global.game_state = Global.GameState.STARTSCREEN
	$AnimationPlayer.play("new_animation")
	await $AnimationPlayer.animation_finished
	emit_signal("start_screen_finished")
	queue_free()

func _input(event):
	if Global.game_state == Global.GameState.STARTSCREEN:
		if event.is_action_pressed("ui_accept") or event is InputEventMouseButton:
			if $AnimationPlayer.is_playing():
				$AnimationPlayer.seek(3.0, true)
				$AnimationPlayer.emit_signal("animation_finished")

func setup():
	isSetup = true
	$Declaration.text = tr("START_SCREEN_LABEL")
	Global.set_font(get_node("Declaration"))
