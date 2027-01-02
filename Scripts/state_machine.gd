extends Node
class_name State_Machine

@export var initial_state : State

var current_state : State
var states : Dictionary = {}

var is_state_locked : bool = false

func _ready():
	# add all the states to the dictionary
	for child in get_children():
		if child is State:
			# make the states names lowercase to prevent problems
			states[child.name.to_lower()] = child
			child.transition.connect(_on_child_transition)
			
	if initial_state:
		current_state = initial_state
		current_state.enter()
		
# -------------------- RUN CURRENT STATE CODE ----------------------------------
func _process(delta : float):
	if current_state:
		current_state.update(delta)
		
func _physics_process(delta : float):
	if current_state:
		current_state.physics_update(delta)
		
## Transition function called on child transition
func _on_child_transition(state, new_state_name):
	# check if we are transitioning from the current state
	if state != current_state:
		print("Failed transition. State != current state")
		return
		
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		print("Failed transition. New state does not exist")
		return
		
	# On successful transition, exit current state, enter new state, and change current_state
	if current_state:
		current_state.exit();
		
	var old_state_name : String = current_state.name.to_lower()
	current_state = new_state
	
	#print("Successful transition from " + old_state_name + " to " + new_state.name.to_lower())
	new_state.enter()
	
## In order to force a transition outside of state triggers (Often as the result of signals)
func force_transition(new_state_name : String):
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		print("Failed transition. New state does not exist")
		return
		
	# On successful transition, exit current state, enter new state, and change current_state
	if current_state:
		current_state.exit();
		
	var old_state_name : String = current_state.name.to_lower()
	current_state = new_state
	
	#print("Successful transition from " + old_state_name + " to " + new_state.name.to_lower())
	new_state.enter()
	
## Forces a change to the desired state and then prevents any state changes until unlocked
func lock_state(lock_state_name : String):
	force_transition(lock_state_name)
	is_state_locked = true
	
## Allows for state changes to occur again
func unlock_state():
	is_state_locked = false
