extends State
class_name Dog_Idle

@export var dog : Dog_Controller

func enter():
	pass
	
func exit():
	pass
	
func update(delta : float):
	super.check_for_state_change(dog.idle_triggers())
	
func physics_update(delta : float):
	pass
	
