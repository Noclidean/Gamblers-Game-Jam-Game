extends Control

var range_cost = 500 * Variables.range_upgrade_level
var note_cost = 1000 * Variables.note_upgrade_level
var score_cost = 2000 * Variables.score_upgrade_level
var ELoss_cost = 300 * Variables.energy_retention_upgrade_level
var EGain_cost = 300 * Variables.energy_gain_upgrade_level

var range_max_lvl = 10
var note_max_lvl = 5
var score_max_lvl = 5
var eloss_max_lvl = 10
var egain_max_lvl = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#set the start next round text
	if Variables.round == 1:
		%"Next Round".text = "Start First Round"
	elif Variables.current_level_complete == true:
		%"Next Round".text = "Go To Level Select"
	else:
		%"Next Round".text = "Start Next Round"
		
	#update money display
	UpdateMoney()
	
	#update levels
	%RangeUpgradeLabel.text = "Lvl: " + str(Variables.range_upgrade_level)
	%NoteUpgradeLabel.text = "Lvl: " + str(Variables.note_upgrade_level)
	%ScoreUpgradeLabel.text = "Lvl: " + str(Variables.score_upgrade_level)
	%EnergyRetentionUpgradeLabel.text = "Lvl: " + str(Variables.energy_retention_upgrade_level)
	%EnergyGainUpgradeLabel.text = "Lvl: " + str(Variables.energy_gain_upgrade_level)
	
	

func UpdateMoney():
	%Money.text = "\n Money: " + str(Variables.money)
	
	range_cost = 500 * Variables.range_upgrade_level
	note_cost = 1000 * Variables.note_upgrade_level
	score_cost = 2000 * Variables.score_upgrade_level
	ELoss_cost = 300 * Variables.energy_retention_upgrade_level
	EGain_cost = 300 * Variables.energy_gain_upgrade_level
	
	%RangeCost.text = "Costs: " + str(range_cost)
	%NoteCost.text = "Costs: " + str(note_cost)
	%ScoreCost.text = "Costs: " + str(score_cost)
	%ElossCost.text = "Costs: " + str(ELoss_cost)
	%EgainCost.text = "Costs: " + str(EGain_cost)
	
	if not Variables.money >= range_cost or not range_max_lvl > Variables.range_upgrade_level:
		%RangeUpgrade.disabled = true
		$CanvasLayer/RangeUpgrade/Error.visible = true
		if not Variables.money >= range_cost:
			$CanvasLayer/RangeUpgrade/Error.text = "Not Enough Money"
		else:
			$CanvasLayer/RangeUpgrade/Error.text = "Highest Level"
	else:
		%RangeUpgrade.disabled = false
		$CanvasLayer/RangeUpgrade/Error.visible = false
	
	if not Variables.money >= note_cost or not note_max_lvl > Variables.note_upgrade_level:
		%NoteUpgrade.disabled = true
		$CanvasLayer/NoteUpgrade/Error.visible = true
		if not Variables.money >= note_cost:
			$CanvasLayer/NoteUpgrade/Error.text = "Not Enough Money"
		else:
			$CanvasLayer/NoteUpgrade/Error.text = "Highest Level"
	else:
		%NoteUpgrade.disabled = false
		$CanvasLayer/NoteUpgrade/Error.visible = false
	
	if not Variables.money >= score_cost or not score_max_lvl > Variables.score_upgrade_level:
		%ScoreUpgrade.disabled = true
		$CanvasLayer/ScoreUpgrade/Error.visible = true
		if not Variables.money >= score_cost:
			$CanvasLayer/ScoreUpgrade/Error.text = "Not Enough Money"
		else:
			$CanvasLayer/ScoreUpgrade/Error.text = "Highest Level"
	else:
		%ScoreUpgrade.disabled = false
		$CanvasLayer/ScoreUpgrade/Error.visible = false
	
	if not Variables.money >= ELoss_cost or not eloss_max_lvl > Variables.energy_retention_upgrade_level:
		%EnergyRetentionUpgrade.disabled = true
		$CanvasLayer/EnergyRetentionUpgrade/Error.visible = true
		if not Variables.money >= ELoss_cost:
			$CanvasLayer/EnergyRetentionUpgrade/Error.text = "Not Enough Money"
		else:
			$CanvasLayer/EnergyRetentionUpgrade/Error.text = "Highest Level"
	else:
		%EnergyRetentionUpgrade.disabled = false
		$CanvasLayer/EnergyRetentionUpgrade/Error.visible = false
	
	if not Variables.money >= EGain_cost or not egain_max_lvl > Variables.energy_gain_upgrade_level:
		%EnergyGainUpgrade.disabled = true
		$CanvasLayer/EnergyGainUpgrade/Error.visible = true
		if not Variables.money >= EGain_cost:
			$CanvasLayer/EnergyGainUpgrade/Error.text = "Not Enough Money"
		else:
			$CanvasLayer/EnergyGainUpgrade/Error.text = "Highest Level"
	else:
		%EnergyGainUpgrade.disabled = false
		$CanvasLayer/EnergyGainUpgrade/Error.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		$CanvasLayer/ConfirmationDialog.popup_centered()


func _on_next_round_pressed() -> void:
	if Variables.current_level_complete:
		match Variables.level:
			"RUZH3D":
				Variables.first_level = true
			"In The Hall":
				Variables.second_level = true
			"Alla Turca":
				Variables.third_level = true
			"March":
				Variables.fourth_level = true
			"I HATE AIR CONDITIONING":
				Variables.fifth_level = true
			
		get_tree().change_scene_to_file("res://scenes/levelselect.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/main_game_level.tscn")
	


#here is a big violation of the dry principle, i am very not happy with but for speed i will not refactor yet
func _on_range_upgrade_pressed() -> void:
	if Variables.money >= range_cost and range_max_lvl > Variables.range_upgrade_level:
		
		Variables.range_upgrade_level += 1
		Variables.money -= range_cost
		
		UpdateMoney()
		
		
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


func _on_note_upgrade_pressed() -> void:
	if Variables.money >= note_cost and note_max_lvl > Variables.note_upgrade_level:
		
		Variables.note_upgrade_level += 1
		Variables.money -= note_cost
		
		UpdateMoney()
		
		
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


func _on_score_upgrade_pressed() -> void:
	if Variables.money >= score_cost and score_max_lvl > Variables.score_upgrade_level:
		
		Variables.score_upgrade_level += 1
		Variables.money -= score_cost
		
		UpdateMoney()
		
		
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


func _on_energy_retention_upgrade_pressed() -> void:
	if Variables.money >= ELoss_cost and eloss_max_lvl > Variables.energy_retention_upgrade_level:
		
		Variables.energy_retention_upgrade_level += 1
		Variables.money -= ELoss_cost
		
		UpdateMoney()
		
		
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


func _on_energy_gain_upgrade_pressed() -> void:
	if Variables.money >= EGain_cost and egain_max_lvl > Variables.energy_gain_upgrade_level:
		
		Variables.energy_gain_upgrade_level += 1
		Variables.money -= EGain_cost
		
		UpdateMoney()
		
		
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


func _on_confirmation_dialog_confirmed() -> void:
	get_tree().change_scene_to_file("res://scenes/levelselect.tscn")
