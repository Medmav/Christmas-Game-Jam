extends State
class_name Player_Idle

@export var player : Player_Controller

# --------------- FUNCTIONS -------------------
func update(delta : float):
	super.check_for_state_change(player.idle_triggers(delta))
