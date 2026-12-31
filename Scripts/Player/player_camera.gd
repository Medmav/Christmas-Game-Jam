extends Camera2D
class_name Player_Camera

@export var player : Player_Controller

@export var state_machine : State_Machine

@export var throw_offset : int = 30

func _physics_process(delta: float) -> void:
	global_position = player.global_position
	if state_machine.current_state:
		if state_machine.current_state.name == "player_throw":
			offset_for_throw()
	
func offset_for_throw():
	var offset_vector : Vector2 = player.global_position.direction_to(get_global_mouse_position()) * throw_offset
	global_position = player.global_position + offset_vector
	
func set_camera_limits(right_limit : int, bottom_limit : int, left_limit : int = 0, top_limit : int = 0):
	set_limit(SIDE_LEFT, left_limit)
	set_limit(SIDE_TOP, top_limit)
	set_limit(SIDE_RIGHT, right_limit)
	set_limit(SIDE_BOTTOM, bottom_limit)
