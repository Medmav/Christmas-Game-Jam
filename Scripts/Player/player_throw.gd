extends State
class_name Player_Throw

const TREAT : PackedScene = preload("res://Christmas Game Jam/Scenes/treat.tscn")

@export var player : Player_Controller
@export var anim : AnimationPlayer
@export var throw_meter_sprite : Sprite2D
@export var player_sprite : Sprite2D

@export var max_throw_distance : int = 200
## Throwing angle in degrees
@export var throw_angle : int = 45
var throw_distance : float
var throw_direction : Vector2
var anim_percent_progress : float
var throw_curve : Curve2D
var starting_hand_pos : Vector2 = Vector2(8, -10)
var starting_pos : Vector2

signal pause_throw_anim()
signal play_throw_anim()

func enter():
	player.velocity = Vector2(0, 0)
	throw_meter_sprite.visible = true
	pause_throw_anim.emit()
	anim.play("throw_meter_charge")

func physics_update(delta : float):
	anim_percent_progress = anim.current_animation_position / anim.current_animation_length
	throw_distance = anim_percent_progress * max_throw_distance
	throw_direction = player.to_local(player.get_global_mouse_position()).normalized()
	look_towards_target()
	set_starting_pos()
	
func update(delta : float):
	super.check_for_state_change(player.throw_triggers(delta))
	
func exit():
	throw_meter_sprite.visible = false
	anim.stop()
	var treat = TREAT.instantiate()
	add_child(treat)
	treat.launch_treat(player.to_global(starting_pos), throw_direction, throw_distance, throw_angle)
	print("treat launched")
	play_throw_anim.emit()
	
func set_starting_pos():
	if player_sprite.flip_h:
		starting_pos = Vector2(-1 * starting_hand_pos.x, starting_hand_pos.y)
	else:
		starting_pos = starting_hand_pos
		
func look_towards_target():
	if throw_direction.x < 0:
		player_sprite.flip_h = true
	else:
		player_sprite.flip_h = false
	
	
