extends Node2D
class_name Word

signal transition(old_state : State, new_state : String)

func enter():
	pass
	
func exit():
	pass
	
func update(delta : float):
	pass
	
func physics_update(delta : float):
	pass
	
func check_for_state_change(new_state : String):
	if new_state != "":
		transition.emit(self, new_state)
