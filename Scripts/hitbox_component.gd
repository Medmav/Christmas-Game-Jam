extends Area2D
class_name Hitbox_Component

@export var health : Health_Component

func damage(attack : Attack):
	if health:
		health.damage(attack)
