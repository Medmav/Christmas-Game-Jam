extends Word
class_name On

@export var darkness : CanvasModulate

func enter():
	darkness.visible = false
	SignalBus.light_on.emit()
