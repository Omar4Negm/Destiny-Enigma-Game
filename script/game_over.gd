extends CanvasLayer


func _on_retry_pressed() -> void:
	SaveSystem.load_game()
	get_tree().change_scene_to_file(SaveSystem.current_scene_path)


func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
