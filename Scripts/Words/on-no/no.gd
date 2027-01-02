extends Word
class_name No

@export var darkness : CanvasModulate

func enter():
	darkness.visible = true
	SignalBus.light_off.emit()
