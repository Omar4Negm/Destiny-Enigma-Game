extends Control

func _ready():
	var continue_button = $"MarginContainer/VBoxContainer/Continue Game"  
	if not SaveSystem.save_file_exists():  
		continue_button.disabled = true

func _on_options_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/option_menu.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()

func _on_continue_game_pressed() -> void:
	SaveSystem.load_game()
	get_tree().change_scene_to_file(SaveSystem.current_scene_path)

func _on_new_game_pressed() -> void:
	SaveSystem.clear_save()
	get_tree().change_scene_to_file("res://scenes/cutscenes/cutscene_beginning.tscn")
