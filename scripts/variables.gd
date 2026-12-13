extends Node

var energy: float = 100
var max_energy = 100
var score: int 


func add_energy(ammount):
	energy += ammount
	energy = clamp(energy, 0, max_energy)

func decrease_energy():
	pass
