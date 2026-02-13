extends Control

func _ready() -> void:
	visible = false
	$option.visible = false

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")

func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")

func testEsc():
	if Input.is_action_just_pressed("esc") and  !get_tree().paused and ! $option.visible:
		visible = true
		pause()
		
	elif Input.is_action_just_pressed("esc") and get_tree().paused and ! $option.visible:
		visible = false
		resume()


func _on_resume_pressed() -> void:
	visible = false
	resume()



func _on_main_menu_pressed() -> void:
	resume()
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_option_pressed() -> void:
	$Panel.visible = false
	$option.visible = true

func _process(_delta: float) -> void:
	testEsc()
	if $option.visible:
		if Input.is_action_just_pressed("esc"):
			$Panel.visible = true
			$option.visible = false


func _on_volume_pressed() -> void:
	pass # Replace with function body.


func _on_back_pressed() -> void:
	$Panel.visible = true
	$option.visible = false
