extends Node2D
class_name Sign_State_Machine

# Scenes
var TEXT_BOX : PackedScene = preload("res://Christmas Game Jam/Scenes/text_box.tscn")

@export var anim : AnimationPlayer
@export var switch_sign : Sign_Controller
@export var text_box : Text_Box

var current_word : Word
var states : Array[Word]

func _ready():
	# add all the states to the dictionary
	for child in get_children():
		if child is Word:
			states.append(child)
			
	if switch_sign.initial_index:
		current_word = states.get(switch_sign.initial_index)
		current_word.enter()
		text_box.display_text(current_word.name)
		
		
# -------------------- RUN CURRENT STATE CODE ----------------------------------
func _process(delta : float):
	if current_word:
		current_word.update(delta)
		
func _physics_process(delta : float):
	if current_word:
		current_word.physics_update(delta)
		
## Function to switch between the two words on the switch_sign
func switch_word():
	print("switching")
	print(current_word)
	print(states)
	# Play exit function of current word
	current_word.exit()
	
	# Get the index of the current word
	var curr_index = states.find(current_word)
	print(current_word)
	print(curr_index)
	
	# index to the other word
	curr_index += 1
	if curr_index >= states.size():
		curr_index = 0
	print(curr_index)
	current_word = states.get(curr_index)
	print(current_word)
	anim.play("switch_sign_flip")
	await get_tree().create_timer(anim.current_animation_length).timeout
	
	# Play the enter function of the new word
	current_word.enter()
	text_box.display_text(current_word.name)
	anim.play("switch_sign")
	print(current_word)
		
