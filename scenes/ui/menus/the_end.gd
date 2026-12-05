extends Control

const FIRST_LEVEL_SCENE := "res://scenes/levels/level_1_arena.tscn"
const MAIN_MENU_SCENE := "res://scenes/ui/menus/main_menu.tscn"

@onready var main_menu_button: Button = $VBoxContainer/MainMenu

func _ready() -> void:
	main_menu_button.grab_focus()

func _on_restart_pressed() -> void:
	AudioManager.play_sfx("click")
	get_tree().paused = false
	GameManager.reset_run()
	get_tree().change_scene_to_file(FIRST_LEVEL_SCENE)

func _on_main_menu_pressed() -> void:
	AudioManager.play_sfx("click")
	get_tree().paused = false
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)