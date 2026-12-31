extends State
class_name Player_Interact

@export var player : Player_Controller

# ---------------- FUNCTIONS -----------------------
func update(delta : float):
	super.check_for_state_change(player.interact_triggers())
