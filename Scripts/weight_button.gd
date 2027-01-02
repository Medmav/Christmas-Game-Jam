extends StaticBody2D
class_name Weight_Button

@export var area2D : Area2D
@export var anim : AnimationPlayer

signal pressed()
signal unpressed()

func _physics_process(delta: float) -> void:
	var colliding_bodies = area2D.get_overlapping_bodies()
	if !colliding_bodies.is_empty():
		anim.play("pressed")
		pressed.emit()
	else:
		anim.play("unpressed")
		unpressed.emit()
