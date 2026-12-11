extends Node

signal energy_changed
signal score_changed

var energy: float = 100
var max_energy = 100
var score: int 
@export var decrease_ammount: float = 20
var perfect_score = 115
var really_good_score = 100
var good_score = 85
var decent_score = 65
func add_energy(ammount):
	energy += ammount
	energy = clamp(energy, 0, max_energy)
func add_score(score_name: String):
	if score_name == "Perfect":
		score += perfect_score
		add_energy(perfect_score/4)
	elif score_name == "Really Good":
		score += really_good_score
		add_energy(really_good_score/4)
	elif score_name == "Good":
		score += good_score
		add_energy(good_score/4)
	elif score_name == "Decent":
		score += decent_score
		add_energy(decent_score/4)
	score_changed.emit()
	energy_changed.emit()

func decrease_energy():
	print("energy")
	energy -= decrease_ammount
	print(energy)
	energy_changed.emit()
