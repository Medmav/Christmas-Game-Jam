extends State
class_name Player_Throw

@export var player : Player_Controller
@export var anim : AnimationPlayer
@export var throw_meter_sprite : Sprite2D

@export var max_throw_distance : int
var throw_distance : float
var anim_percent_progress : float

func enter():
	throw_meter_sprite.visible = true
	anim.play("throw_meter_charge")

func physics_update(delta : float):
	anim_percent_progress = anim.current_animation_position / anim.current_animation_length
	throw_distance = anim_percent_progress * max_throw_distance
	
func update(delta : float):
	super.check_for_state_change(player.throw_triggers(delta))
	
func exit():
	throw_meter_sprite.visible = false
