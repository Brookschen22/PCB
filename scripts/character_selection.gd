extends Panel
var current_character = 0
@onready var characters = $Characters.get_children()
var tween: Tween
var parent = get_parent()


func _ready() -> void:
	current_character = 0
	self.modulate.a = 0;
	create_tween().tween_property(self, "modulate:a", 1.0, 0.3)
	

func _input(event):
	if event.is_action_pressed("left"):
		print_debug("Character selection: left pressed")
		slide()
	
	if event.is_action_pressed("right"):
		print_debug("Character selection: right pressed")
		slide(false)
	
	if event.is_action_pressed("back"):
		print_debug("Esc pressed")
		$Back.emit_signal("pressed")
	
	if event.is_action_pressed("confirm"):
		var selected = characters[current_character]
		print_debug("character confirmed: %s" % selected)
		Global.character_selected = current_character
		tween = create_tween()
		await tween.tween_property(parent, "modulate:a", 0, 1.0)
		Global.emit_signal("game_start")
		

func slide(left=true):
	print_debug("Slide begins")
	tween = create_tween()
	tween.set_parallel(true)
	if left == true and current_character == 0:
		return
	if left == false and current_character == characters.size()-1:
		return
	if left:
		print_debug("Slide left, current character: ", current_character)
		move_to_left(characters[current_character-1], true)
		move_to_right(characters[current_character])
		current_character -= 1
	else:
		print_debug("Slide right, current character: ", current_character)
		move_to_left(characters[current_character])
		move_to_right(characters[current_character+1], true)
		current_character += 1


func move_to_left(node, trans=false):
	print_debug("Node: ", node)
	if not trans:
		tween.tween_property(node, "position", Vector2(-864, 162), 0.2)
		tween.tween_property(node, "scale", Vector2(0.5, 0.5), 0.2)
	else:
		tween.tween_property(node, "position", Vector2(0, 0), 0.2)
		tween.tween_property(node, "scale", Vector2(1, 1), 0.2)


func move_to_right(node, trans=false):
	print_debug("Node: ", node)
	if not trans:
		tween.tween_property(node, "position", Vector2(1440, 162), 0.2)
		tween.tween_property(node, "scale", Vector2(0.5, 0.5), 0.2)
	else:
		tween.tween_property(node, "position", Vector2(0, 0), 0.2)
		tween.tween_property(node, "scale", Vector2(1, 1), 0.2)


func _on_left_pressed() -> void:
	print_debug("Pressed")
	slide()


func _on_right_pressed() -> void:
	print_debug("Pressed")
	slide(false)


func _on_back_pressed() -> void:
	await create_tween().tween_property(self, "modulate:a", 0.0, 0.3)
	queue_free()
