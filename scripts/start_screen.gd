extends Control
signal start_screen_finished
var isSetup = false
var character_list = []

#func _ready() -> void:
	#TranslationServer.set_locale("zh_CN")
	#display()

func display():
	print("Start displaying start screen")
	if not isSetup:
		print("Setup start screen")
		setup()
	Global.game_state = Global.GameState.STARTSCREEN
	print("Set gamestate to startscreen")
	$AnimationPlayer.play("new_animation")
	print("Start playing start screen animation")
	await $AnimationPlayer.animation_finished
	print("Start screen animation finished")
	emit_signal("start_screen_finished")
	print("Remove start screen from the scenes")
	queue_free()

func _input(event):
	if Global.game_state == Global.GameState.STARTSCREEN:
		if event.is_action_pressed("ui_accept") or event is InputEventMouseButton:
			print("Skip start screen animation")
			if $AnimationPlayer.is_playing():
				$AnimationPlayer.seek(3.0, true)
				$AnimationPlayer.emit_signal("animation_finished")
				print("Set start screen animation to the end and emit signal")

func setup():
	isSetup = true
	$Declaration.text = tr("START_SCREEN_LABEL")
	print("Translate start screen text")
	Global.set_font(get_node("Declaration"))
	print("Set start screen font")
