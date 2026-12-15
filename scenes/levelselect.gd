extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	init()

func init():
	if Variables.first_level == true:
		%"2nd Level".disabled = false
	else:
		%"2nd Level".disabled = true
	
	if Variables.second_level == true:
		%"3rd Level".disabled = false
		%"4th Level".disabled = false
	else:
		%"3rd Level".disabled = true
		%"4th Level".disabled = true
	if Variables.third_level == true and Variables.fourth_level == true:
		%"5th Level".disabled = false
	else:
		%"5th Level".disabled = true
		
	if Variables.fifth_level == true:
		%"Seceret Code".visible = true
	else:
		%"Seceret Code".visible = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func reset_variables():
	Variables.money = 0
	Variables.range_multiplier = 1
	Variables.note_multiplier = 1
	Variables.score_multiplier = 1
	Variables.loss_multiplier = 1
	Variables.gain_multiplier = 1

	Variables.range_upgrade_level = 1
	Variables.note_upgrade_level = 1
	Variables.score_upgrade_level = 1
	Variables.energy_retention_upgrade_level = 1
	Variables.energy_gain_upgrade_level = 1
	
	Variables.round = 1
	Variables.current_level_complete = false

func _on_1st_level_pressed() -> void:
	Variables.level = "RUZH3D"
	reset_variables()
	get_tree().change_scene_to_file("res://scenes/shop.tscn")


func _on_2nd_level_pressed() -> void:
	Variables.level = "In The Hall"
	reset_variables()
	get_tree().change_scene_to_file("res://scenes/shop.tscn")


func _on_3rd_level_pressed() -> void:
	Variables.level = "Alla Turca"
	reset_variables()
	get_tree().change_scene_to_file("res://scenes/shop.tscn")


func _on_4th_level_pressed() -> void:
	Variables.level = "March"
	reset_variables()
	get_tree().change_scene_to_file("res://scenes/shop.tscn")


func _on_5th_level_pressed() -> void:
	Variables.level = "I HATE AIR CONDITIONING"
	reset_variables()
	get_tree().change_scene_to_file("res://scenes/shop.tscn")


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_seceret_level_pressed() -> void:
	if $CanvasLayer/TextEdit.text.to_lower() == "flower man":
		Variables.level = "Flower_Man"
		reset_variables()
		get_tree().change_scene_to_file("res://scenes/shop.tscn")
	elif $CanvasLayer/TextEdit.text.to_lower() == "allofem":
		Variables.second_level = true
		Variables.third_level = true
		Variables.fourth_level = true
		Variables.fifth_level = true
		init()
