extends State
class_name Dog_Run

@export var dog : Dog_Controller
@export var nav_agent : NavigationAgent2D
@export var interact_area : Area2D

## Target of the dog
var target : Vector2
## Radius of the target area centered around the target
var target_distance : int = 10
## Radius of each path point in which a path point is considered to have been reached
var path_distance : int = 20
## If the navigation is ready for another target
var nav_ready : bool = false

func enter():
	nav_agent.path_desired_distance = path_distance
	nav_agent.target_desired_distance = target_distance
	
	# Defer call until idle and navigation is set up
	actor_setup.call_deferred()
	
func exit():
	pass
	
func update(delta : float):
	pass
	
func physics_update(delta : float):
	
	if !dog.is_fetching && dog.player.global_position != target && dog.treat_queue.is_empty():
		nav_ready = false
		target = dog.find_player_target()
		set_target(target)
		
	if nav_agent.is_navigation_finished():
		if dog.set_treat_target():
			pass
		else:
			super.check_for_state_change("dog_idle")
		
	var curr_dog_pos = dog.global_position
	var next_path_pos = nav_agent.get_next_path_position()
	
	dog.velocity = curr_dog_pos.direction_to(next_path_pos) * dog.move_speed
	dog.move_and_slide()
	
func actor_setup():
	# Wait for the first physics frame so the NavigationServer can sync.
	await get_tree().physics_frame
	
	set_target(target)
	print("Dog nav set up")
	
func set_target(new_target : Vector2):
	nav_agent.target_position = new_target
	
	
func _on_nav_interval_timeout() -> void:
	nav_ready = true
	
func interact_with_world():
	var colliding_objects = interact_area.get_overlapping_bodies()
	for obj in colliding_objects:
		if obj.is_in_group("interactables"):
			obj.interact()
