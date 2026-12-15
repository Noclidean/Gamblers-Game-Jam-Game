extends Node2D

signal IncrementScore(incr: int)

signal IncrementCombo()
signal ResetCombo()

signal CreateFallingKey(button_name: String)
signal KeyListenerPress(button_name: String, array_num: int)

signal DecreaseEnergy(ammount: int)
signal IncreaseEnergy(ammount: int)
signal EnergyDepleted(score: int)

signal Miss()
