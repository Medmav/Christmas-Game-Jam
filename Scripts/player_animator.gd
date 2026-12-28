extends Node2D
class_name Player_Animator

@export var anim : AnimationPlayer
@export var state_machine : State_Machine
@export var sprite : Sprite2D
@export var player : Player_Controller

## If an uninterrutible animation is playing
var uninterruptible_anim : bool = false

func _physics_process(delta : float):
	# Playing animation associated with state
	if !uninterruptible_anim:
		if state_machine.current_state:
			anim.play(state_machine.current_state.name.to_lower())
		
	# Flipping sprite depending upon direction going in
	if player.velocity.x > 0:
		sprite.flip_h = false
	elif player.velocity.x < 0:
		sprite.flip_h = true
		
		
## Stops the standard state animation in order to play a designated animation
func force_play_anim(anim_name : String):
	anim.play(anim_name)
	uninterruptible_anim = true
	await get_tree().create_timer(anim.current_animation_length).timeout
	uninterruptible_anim = false
