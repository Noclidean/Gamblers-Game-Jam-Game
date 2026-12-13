extends Control

var range_cost = 500 * Variables.range_upgrade_level
var note_cost = 1000 * Variables.note_upgrade_level
var score_cost = 2000 * Variables.score_upgrade_level
var ELoss_cost = 300 * Variables.energy_retention_upgrade_level
var EGain_cost = 300 * Variables.energy_gain_upgrade_level

var range_max_lvl = 5
var note_max_lvl = 5
var score_max_lvl = 5
var eloss_max_lvl = 5
var egain_max_lvl = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	UpdateMoney()

func UpdateMoney():
	%Money.text = "Money: " + str(Variables.money)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_next_round_pressed() -> void:
	#temporary bassic functionality
	get_tree().change_scene_to_file("res://scenes/main_game_level.tscn")


func _on_range_upgrade_pressed() -> void:
	if Variables.money >= range_cost and range_max_lvl > Variables.range_upgrade_level:
		
		Variables.range_upgrade_level += 1
		Variables.money -= range_cost
		
		UpdateMoney()
		range_cost = 500 * Variables.range_upgrade_level
		
		match Variables.range_upgrade_level:
			2:
				Variables.range_multiplier = 1.5
			3:
				Variables.range_multiplier = 2
			4:
				Variables.range_multiplier = 2.5
			5:
				Variables.range_multiplier = 3
		
		%RangeUpgradeLabel.text = "Lvl: " + str(Variables.range_upgrade_level)
		if not Variables.money >= range_cost or not range_max_lvl > Variables.range_upgrade_level:
			%RangeUpgrade.disabled = true
		
		


func _on_note_upgrade_pressed() -> void:
	if Variables.money >= note_cost and note_max_lvl > Variables.note_upgrade_level:
		
		Variables.note_upgrade_level += 1
		Variables.money -= note_cost
		
		UpdateMoney()
		note_cost = 1000 * Variables.note_upgrade_level
		
		match Variables.note_upgrade_level:
			2:
				Variables.note_multiplier = 1.5
			3:
				Variables.note_multiplier = 2
			4:
				Variables.note_multiplier = 2.5
			5:
				Variables.note_multiplier = 3
		
		%NoteUpgradeLabel.text = "Lvl: " + str(Variables.note_upgrade_level)
		if not Variables.money >= note_cost or not note_max_lvl > Variables.note_upgrade_level:
			%NoteUpgrade.disabled = true


func _on_score_upgrade_pressed() -> void:
	if Variables.money >= score_cost and score_max_lvl > Variables.score_upgrade_level:
		
		Variables.score_upgrade_level += 1
		Variables.money -= score_cost
		
		UpdateMoney()
		score_cost = 2000 * Variables.score_upgrade_level
		
		match Variables.score_upgrade_level:
			2:
				Variables.score_multiplier = 1.5
			3:
				Variables.score_multiplier = 2
			4:
				Variables.score_multiplier = 2.5
			5:
				Variables.score_multiplier = 3
		
		%ScoreUpgradeLabel.text = "Lvl: " + str(Variables.score_upgrade_level)
		if not Variables.money >= score_cost or not score_max_lvl > Variables.score_upgrade_level:
			%ScoreUpgrade.disabled = true


func _on_energy_retention_upgrade_pressed() -> void:
	if Variables.money >= ELoss_cost and eloss_max_lvl > Variables.energy_retention_upgrade_level:
		
		Variables.energy_retention_upgrade_level += 1
		Variables.money -= ELoss_cost
		
		UpdateMoney()
		ELoss_cost = 300 * Variables.energy_retention_upgrade_level
		
		match Variables.energy_retention_upgrade_level:
			2:
				Variables.loss_multiplier = 1.5
			3:
				Variables.loss_multiplier = 2
			4:
				Variables.loss_multiplier = 2.5
			5:
				Variables.loss_multiplier = 3
		
		%EnergyRetentionUpgradeLabel.text = "Lvl: " + str(Variables.energy_retention_upgrade_level)
		if not Variables.money >= ELoss_cost or not eloss_max_lvl > Variables.energy_retention_upgrade_level:
			%EnergyRetentionUpgrade.disabled = true


func _on_energy_gain_upgrade_pressed() -> void:
	if Variables.money >= EGain_cost and egain_max_lvl > Variables.energy_gain_upgrade_level:
		
		Variables.energy_gain_upgrade_level += 1
		Variables.money -= EGain_cost
		
		UpdateMoney()
		EGain_cost = 300 * Variables.energy_gain_upgrade_level
		
		match Variables.energy_gain_upgrade_level:
			2:
				Variables.gain_multiplier = 1.5
			3:
				Variables.gain_multiplier = 2
			4:
				Variables.gain_multiplier = 2.5
			5:
				Variables.gain_multiplier = 3
		
		%EnergyGainUpgradeLabel.text = "Lvl: " + str(Variables.energy_gain_upgrade_level)
		if not Variables.money >= EGain_cost or not egain_max_lvl > Variables.energy_gain_upgrade_level:
			%EnergyGainUpgrade.disabled = true
