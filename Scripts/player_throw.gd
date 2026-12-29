extends State
class_name Player_Throw

@export var player : Player_Controller
@export var anim : AnimationPlayer
@export var throw_meter_sprite : Sprite2D
@export var throw_path : Path2D
@export var treat_follow : PathFollow2D
@export var player_sprite : Sprite2D

@export var max_throw_distance : int
@export var max_throw_height : int
var throw_distance : float
var throw_height : float
var anim_percent_progress : float
var throw_curve : Curve2D
var starting_hand_pos : Vector2 = Vector2(7, 7)
var curve_points : Array[Vector2] = [starting_hand_pos, Vector2(0, 0), Vector2(0, 0)]

signal pause_throw_anim()
signal play_throw_anim()

func enter():
	player.velocity = Vector2(0, 0)
	throw_curve = throw_path.curve
	throw_meter_sprite.visible = true
	pause_throw_anim.emit()
	anim.play("throw_meter_charge")

func physics_update(delta : float):
	anim_percent_progress = anim.current_animation_position / anim.current_animation_length
	throw_distance = anim_percent_progress * max_throw_distance
	throw_height = anim_percent_progress * max_throw_height
	create_throw_path()
	
func update(delta : float):
	super.check_for_state_change(player.throw_triggers(delta))
	
func exit():
	throw_meter_sprite.visible = false
	anim.stop()
	play_throw_anim.emit()
	
## Creates the three points used for mapping out the path
func create_throw_path():
	var direction = 1
	if player_sprite.flip_h:
		direction = -1
	# sets starting position
	curve_points.set(0, Vector2(direction * starting_hand_pos.x, starting_hand_pos.y))
	# sets the apex of the throw
	var apex_point = Vector2(throw_distance / 2, throw_height) + starting_hand_pos
	curve_points.set(1, Vector2(direction * apex_point.x, apex_point.y))
	# sets the end of the throw
	var end_point = Vector2(throw_distance, 0) + starting_hand_pos
	curve_points.set(2, Vector2(direction * end_point.x, end_point.y))
	
	throw_curve.clear_points()
	for p in curve_points:
		throw_curve.add_point(p)
