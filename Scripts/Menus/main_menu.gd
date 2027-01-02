extends Node2D

var button_type : String

func _physics_process(delta : float):
	match button_type:
		"play":
			$"Fade Transition/AnimationPlayer".play("fade_out")
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file("res://Christmas Game Jam/Scenes/Levels/tutorial_level.tscn")
		"levels":
			$"Fade Transition/AnimationPlayer".play("fade_out")
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file("res://Christmas Game Jam/Scenes/Menus/levels_menu.tscn")
		"exit":
			get_tree().quit()


func _on_play_pressed() -> void:
	button_type = "play"


func _on_levels_pressed() -> void:
	button_type = "levels"


func _on_exit_pressed() -> void:
	button_type = "exit"
