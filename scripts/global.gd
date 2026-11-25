extends Node
var game_state: GameState
var font = load("res://assets/fonts/zpix.ttf")
var sound_effect_volume = 100
var character_selected = null
signal game_start

enum GameState{
	STARTSCREEN,
	MAINMENU,
	RUNNING
}

const STAGE1INDEX = 0


func set_all_font_size(node, size: float):
	if node is Label:
		node.add_theme_font_size_override("font_size", size)
	if node.get_child_count() != 0:
		for i in node.get_children():
			set_all_font_size(i, size)
	return

func set_font(node):
	if node is Label:
		node.add_theme_font_override("font", font)
	if node.get_child_count() != 0:
		for i in node.get_children():
			set_font(i)
	return

func set_all_text_color(node, color):
	if node is Label:
		node.add_theme_color_override("font_color", color)
	if node.get_child_count() != 0:
		for i in node.get_children():
			set_all_text_color(i, color)
	return

func index_to_language(index) -> String:
	match index:
		0.0, 0:
			return "en"
		1.0, 1:
			return "zh_CN"
	return ""

func language_to_index(language):
	match language:
		"en":
			return 0
		"zh_CN":
			return 1
