extends Panel
const NUMBER_OF_CHARACTERS = 3
var current_character = get_children()


func _ready() -> void:
	current_character = 1


func _input(event):
	print("Character selection: input readed")
	
	if event.is_action_pressed("left"):
		print("Character selection: left pressed")
		move_to_left()
	
	if event.is_action_pressed("right"):
		print("Character selection: right pressed")
		move_to_right()


func move_to_left():
	pass


func move_to_right():
	pass
