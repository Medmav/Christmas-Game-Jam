extends CharacterBody2D
class_name Player_Controller

#region Booleans
var is_running : bool = false

#endregion
@export var state_machine : State_Machine
@export var camera : Player_Camera
@export var light : PointLight2D

@export_group("Physics Settings")
## Force pushing back on the player when they run and stop pressing the run key
@export var friction : int = 100

@export_group("Run Settings", "run_")
## Max Speed at which the player runs
@export var run_max_speed : int = 110

@export_group("Camera Settings", "camera_")
## Left camera limit
@export var camera_left_limit : int = 0
## Top camera limit
@export var camera_top_limit : int = 0
## Right camera limit
@export var camera_right_limit : int
## Bottom camera limit
@export var camera_bottom_limit : int


# ------------------ FUNCTIONS ------------------------

func _ready() -> void:
	camera.set_camera_limits(camera_right_limit, camera_bottom_limit, camera_left_limit, camera_top_limit)
	SignalBus.light_off.connect(_on_light_off)
	SignalBus.light_on.connect(_on_light_on)

#region Physics Processes
## Applies all necessary functions for typically each state (Bundles physics functions)
func apply_processes(delta : float):
	apply_friction(delta)
	move_and_slide()
	
## Applies friction
func apply_friction(delta : float):
	if velocity.length() > run_max_speed:
		velocity = velocity.normalized() * run_max_speed
		
	var slowed_velo_length = velocity.length() - (friction * delta)
	
	# Should be positive if they are going in the same direction, negative if in opposite directions
	if slowed_velo_length * velocity.length() > 0:
		velocity = velocity.normalized() * slowed_velo_length
	else:
		velocity = Vector2(0, 0)
	
#endregion

#region Player Input
## Contains all input for the player run state
func run_input(delta : float):
	move_input(delta)
		

#endregion

#region State Triggers
## Contains all triggers for the player run state
func run_triggers() -> String:
	if velocity == Vector2(0, 0) && !is_running:
		return "player_idle"
	if Input.is_action_just_pressed("throw"):
		return "player_throw"
	if Input.is_action_just_pressed("interact"):
		return "player_interact"
	return ""
	
## Contains all triggers for the player idle state
func idle_triggers(delta : float) -> String:
	if move_input(delta) == true:
		return "player_run"
	if Input.is_action_just_pressed("throw"):
		return "player_throw"
	if Input.is_action_just_pressed("interact"):
		return "player_interact"
	return ""
	
func throw_triggers(delta : float) -> String:
	if Input.is_action_just_released("throw"):
		return "player_idle"
	return ""

#endregion

#region Helper and Useful Functions
## moves the player left
func move_left(delta : float):
	velocity.x = -run_max_speed
	
## Moves the player right
func move_right(delta : float):
	velocity.x = run_max_speed
	
## Moves the player up
func move_up(delta : float):
	velocity.y = -run_max_speed
	
## Moves the player down
func move_down(delta : float):
	velocity.y = run_max_speed
		
#endregion

#region Input Helper Functions

## All the movement options, if any of them are pressed it returns 1 if not return 0
func move_input(delta : float) -> bool:
	var moving : int = 0
	if Input.is_action_just_released("move_left"):
		velocity.x = 0
		is_running = false
	if Input.is_action_just_released("move_right"):
		velocity.x = 0
		is_running = false
	if Input.is_action_just_released("move_down"):
		velocity.y = 0
		is_running = false
	if Input.is_action_just_released("move_up"):
		velocity.y = 0
		is_running = false
	if Input.is_action_pressed("move_left"):
		move_left(delta)
		is_running = true
	if Input.is_action_pressed("move_right"):
		move_right(delta)
		is_running = true
	if Input.is_action_pressed("move_down"):
		move_down(delta)
		is_running = true
	if Input.is_action_pressed("move_up"):
		move_up(delta)
		is_running = true
		
	return is_running
		
func interact_input(delta : float):
	if Input.is_action_just_pressed("interact"):
		pass
		
#endregion

#region Signal Listeners
func _on_light_off():
	light.visible = true
	
func _on_light_on():
	light.visible = false

#endregion
