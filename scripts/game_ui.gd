extends Control

var score: int = 0
var combo_count: int = 0

var energy: float = 100
var max_energy: float = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signals.IncrementScore.connect(IncrementScore)
	Signals.IncrementCombo.connect(IncrementCombo)
	Signals.ResetCombo.connect(ResetCombo)
	Signals.IncreaseEnergy.connect(IncreaseEnergy)
	Signals.DecreaseEnergy.connect(DecreaseEnergy)


func IncrementScore(incr: int):
	score += incr
	%ScoreLabel.text = "%s pts" %score
	
func IncrementCombo():
	combo_count += 1
	%ComboLabel.text = "%sX Combo" %combo_count
	
func ResetCombo():
	combo_count = 0
	%ComboLabel.text = "0X Combo"

func IncreaseEnergy(ammount):
	energy = clamp(0, (energy + ammount), max_energy)
	%EnergyBar.value = energy
	
func DecreaseEnergy(ammount):
	if energy <= 0:
		Signals.EnergyDepleted.emit(score)
	energy -= ammount
	%EnergyBar.value = energy
