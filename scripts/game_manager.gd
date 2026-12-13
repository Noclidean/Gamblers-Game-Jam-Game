extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signals.EnergyDepleted.connect(EnergyDepleted)

func EnergyDepleted(score: int):
	if Variables.no_fail == true:
		pass
	else:
		Variables.round += 1
		Variables.money = (score/16)
		get_tree().change_scene_to_file("res://scenes/shop.tscn")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
