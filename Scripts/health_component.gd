extends Node2D
class_name Health_Component

@export var MAX_HEALTH : int

var health : int

signal died()

func damage(attack : Attack):
	health -= attack.damage
	if health <= 0:
		died.emit()
