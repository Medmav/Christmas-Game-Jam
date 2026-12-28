extends Camera2D
class_name Player_Camera

@export var player : Player_Controller

func _physics_process(delta: float) -> void:
	global_position = player.global_position
