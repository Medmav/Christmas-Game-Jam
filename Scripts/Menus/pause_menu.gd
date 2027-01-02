extends Control

@export var anim : AnimationPlayer

func _ready() -> void:
	anim.play("RESET")

func resume():
	get_tree().paused = false
	anim.play_backwards("blur")
	
func pause():
	get_tree().paused = true
	anim.play("blur")
	
func _on_resume_pressed():
	resume()
	
func _on_exit_pressed():
	resume()
	get_tree().change_scene_to_file("res://Christmas Game Jam/Scenes/Menus/main_menu.tscn")
	
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		if !get_tree().paused:
			pause()
		elif get_tree().paused:
			resume()
	
