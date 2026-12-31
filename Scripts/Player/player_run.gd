extends State
class_name Player_Run

@export var player : Player_Controller

# ---------------- FUNCTIONS -----------------------

func physics_update(delta : float):
	player.run_input(delta)
	player.apply_processes(delta)
	
func update(delta : float):
	super.check_for_state_change(player.run_triggers())
	
