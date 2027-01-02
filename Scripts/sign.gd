extends StaticBody2D
class_name Sign_Controller

@export var state_machine : Sign_State_Machine
@export var initial_index : int
@export var light : PointLight2D
	
	
func _ready() -> void:
	SignalBus.light_off.connect(_on_light_off)
	SignalBus.light_on.connect(_on_light_on)

func interact():
	state_machine.switch_word()
	
func _physics_process(delta : float) -> void:
	if Input.is_action_just_pressed("debug"):
		interact()
		
func _on_light_off():
	light.visible = true
	
func _on_light_on():
	light.visible = false
