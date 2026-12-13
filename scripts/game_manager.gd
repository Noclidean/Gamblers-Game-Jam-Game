extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signals.EnergyDepleted.connect(EnergyDepleted)

func EnergyDepleted(score: int):
	Variables.round += 1
	Variables.money = score
	get_tree().change_scene_to_file("res://scenes/shop.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
