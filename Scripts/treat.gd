extends CharacterBody2D
class_name Treat

@export var hitbox : Hitbox_Component

var initial_speed : float
var throw_angle_degrees : float
const GRAVITY = 9.8
var time : float = 0.0

var initial_position : Vector2
var throw_direction : Vector2

var z_axis : float
var is_launch : bool = false
var is_treat_landed : bool = false

## multiplies the time variable in order to speed up the physics equation
@export var speed_mult : float

func _process(delta : float):
	picked_up()
	
	time += delta * speed_mult
	
	if is_launch:
		# y = (v0 * sin(theta))t - 1/2 * g * t^2
		z_axis = (initial_speed * sin(deg_to_rad(throw_angle_degrees))) * time - 0.5 * GRAVITY * pow(time, 2)
		
		# if off the ground
		if z_axis > 0:
			var x_axis : float = initial_speed * cos(deg_to_rad(throw_angle_degrees)) * time
			global_position = initial_position + throw_direction * x_axis # Move everything along the "x_axis"
			
			$Projectile.position.y = -z_axis
		else:
			if !is_treat_landed:
				treat_landed(global_position)
			
func _physics_process(delta: float) -> void:
	bounce_off_walls()

func treat_landed(pos : Vector2):
	#print("treat landed")
	is_treat_landed = true
	SignalBus.treat_landed.emit(pos)
		

func launch_treat(initial_pos : Vector2, direction : Vector2, desired_distance : float, desired_angle_deg : float):
	initial_position = initial_pos
	throw_direction = direction.normalized()
	
	throw_angle_degrees = desired_angle_deg
	# Find initial speed (R = v0^2 * sin(2 * theta) / g)
	initial_speed = pow(desired_distance * GRAVITY / sin(2 * deg_to_rad(desired_angle_deg)), 0.5)
	
	global_position = initial_pos
	time = 0.0
	
	z_axis = 0.1
	is_launch = true
	
func picked_up():
	var colliding_objects = hitbox.get_overlapping_bodies()
	for obj in colliding_objects:
		if obj is Dog_Controller:
			#print("Freeing ball")
			SignalBus.treat_picked_up.emit(global_position)
			queue_free()
			
func bounce_off_walls():
	var colliding_objects = hitbox.get_overlapping_bodies()
	for obj in colliding_objects:
		if obj is TileMapLayer:
			is_launch = false
			$Projectile.position.y = move_toward($Projectile.position.y, 0.0, GRAVITY / 3)
			if !is_treat_landed:
				treat_landed(global_position)
	
	
