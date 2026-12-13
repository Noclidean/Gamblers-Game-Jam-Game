extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signals.EnergyDepleted.connect(EnergyDepleted)

func EnergyDepleted():
	get_tree().quit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
