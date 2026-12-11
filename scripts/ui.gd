extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Variables.energy_changed.connect(on_energy_changed)
	Variables.score_changed.connect(on_score_changed)
	%Energy.value = Variables.energy
	%Score.text = "Score: %s" %Variables.score

func on_energy_changed():
	%Energy.value = Variables.energy
func on_score_changed():
	%Score.text = "Score: %s" %Variables.score

func _process(delta: float) -> void:
	pass
