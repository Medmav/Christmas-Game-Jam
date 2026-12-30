extends CharacterBody2D
class_name Dog_Controller

#region Booleans
var is_fetching : bool = false
#endregion

@export var player : Player_Controller
@export var anim : Dog_Animator
@export var state_machine : State_Machine

@export_group("States", "dog_")
@export var run_state : Dog_Run
@export var eat_state : Dog_Eat
@export var idle_state : Dog_Idle

## The minimum distance centered around the player the dog will begin moving towards the player
@export var call_range : int
## The radius at which the dog will switch to idle when getting close to the player
@export var idle_range : int
## How fast the dog moves
@export var move_speed : int
## Acceptable location for the treat
@export var treat_radius : int = 10

var target : Vector2

var distance_from_player : float

func _ready() -> void:
	SignalBus.treat_landed.connect(_on_treat_landed)
	SignalBus.treat_picked_up.connect(_on_treat_picked_up)

#region State Triggers
## Contains all eat triggers
func eat_triggers() -> String:
	return ""

## Contains all idle triggers
func idle_triggers() -> String:
	if !within_player_range() && !is_fetching:
		run_state.target = find_player_target()
		print("Player gposition: ", player.global_position, " Target: ", run_state.target)
		run_state.target_distance = treat_radius
		return "dog_run"
	return ""
	
## Contains all run triggers
func run_triggers() -> String:
	return ""
	
#endregion

#region Helper Functions
func within_player_range() -> bool:
	if get_distance_from_player() <= call_range:
		return true
	return false
	
func get_distance_from_player() -> float:
	distance_from_player = abs((player.global_position - global_position).length())
	return distance_from_player
	
func find_player_target() -> Vector2:
	return player.global_position + player.global_position.direction_to(global_position) * idle_range
#endregion

#region Signal Listeners
func _on_treat_landed(pos : Vector2):
	is_fetching = true
	run_state.target_distance = treat_radius
	run_state.target = pos
	state_machine.force_transition("dog_run")
	
func _on_treat_picked_up():
	print("treat picked up")
	anim.force_play_anim("dog_eat")
	is_fetching = false
	print("is_fetching = ", is_fetching)
	
#endregion
