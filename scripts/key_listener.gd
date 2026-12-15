extends Node2D

@onready var falling_key = preload("res://scenes/falling_key.tscn")
@onready var score_text = preload("res://scenes/score_press_text.tscn")
@export var key_name: String = ""

var falling_key_queue = []

var hit_range: float = 200 * Variables.range_multiplier

var miss_cost = 30 / Variables.loss_multiplier

var perfect_press_threshold: float = 30 * Variables.range_multiplier
var great_press_threshold: float = 50 * Variables.range_multiplier
var good_press_threshold: float = 80 * Variables.range_multiplier
var decent_press_threshold: float = 100 * Variables.range_multiplier

var perfect_press_score = 250 * Variables.score_multiplier
var great_press_score = 100 * Variables.score_multiplier
var good_press_score = 50 * Variables.score_multiplier
var decent_press_score = 20 * Variables.score_multiplier

var perfect_press_energy = 15 * Variables.gain_multiplier
var great_press_energy = 10 * Variables.gain_multiplier
var good_press_energy = 5 * Variables.gain_multiplier
var decent_press_energy = 1 * Variables.gain_multiplier

func _ready() -> void:
	Signals.CreateFallingKey.connect(CreateFallingKey)


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed(key_name):
		Signals.KeyListenerPress.emit(key_name, self.frame)
	
	if falling_key_queue.size() > 0:
		if falling_key_queue.front().has_passed:
			falling_key_queue.pop_front()
			
			var st_inst = score_text.instantiate()
			get_tree().get_root().call_deferred("add_child", st_inst)
			st_inst.SetTextInfo("MISS")
			st_inst.global_position = global_position + Vector2(30, -20)
			Signals.ResetCombo.emit()
			Signals.DecreaseEnergy.emit(miss_cost)
			
		elif Input.is_action_just_pressed(key_name):
			var key_to_pop = falling_key_queue.front()
			
			var distance_from_pass: int = abs(global_position.y - key_to_pop.global_position.y)
			#print(distance_from_pass)
			var press_score_text: String = ""
			if distance_from_pass < hit_range:
				falling_key_queue.pop_front()
				#perfect
				if distance_from_pass < perfect_press_threshold:
					Signals.IncrementScore.emit(perfect_press_score)
					Signals.IncrementCombo.emit()
					@warning_ignore("integer_division")
					Signals.IncreaseEnergy.emit((perfect_press_energy))
					press_score_text = "PERFECT"
				#great
				elif distance_from_pass < great_press_threshold:
					Signals.IncrementScore.emit(great_press_score)
					Signals.IncrementCombo.emit()
					@warning_ignore("integer_division")
					Signals.IncreaseEnergy.emit((great_press_energy))
					press_score_text = "GREAT"
				#good
				elif distance_from_pass < good_press_threshold:
					Signals.IncrementScore.emit(good_press_score)
					Signals.IncrementCombo.emit()
					@warning_ignore("integer_division")
					Signals.IncreaseEnergy.emit((good_press_energy))
					press_score_text = "GOOD"
				#decent
				elif distance_from_pass < decent_press_threshold:
					Signals.IncrementScore.emit(decent_press_score)
					Signals.IncrementCombo.emit()
					@warning_ignore("integer_division")
					Signals.IncreaseEnergy.emit((decent_press_energy))
					press_score_text = "DECENT"
				#miss
				else:
					Signals.ResetCombo.emit()
					Signals.DecreaseEnergy.emit(miss_cost)
					press_score_text = "MISS"
				
				key_to_pop.queue_free()
				
				var st_inst = score_text.instantiate()
				var tree = get_tree()
				if tree == null or tree.current_scene == null:
					return
				tree.current_scene.add_child.call_deferred(st_inst)
				st_inst.SetTextInfo(press_score_text)
				st_inst.global_position = global_position + Vector2(30, -20)
	


func CreateFallingKey(button_name: String):
	
	if button_name == key_name:
		if randf()<(Variables.note_upgrade_level -1) * 0.125:
			pass
		else:
			var fk_inst = falling_key.instantiate()
			get_tree().current_scene.add_child.call_deferred(fk_inst)
			fk_inst.Setup(position.x, self.frame + 4)
			
			falling_key_queue.append(fk_inst)


func _on_random_spawn_timer_timeout() -> void:
	#CreateFallingKey()
	$RandomSpawnTimer.wait_time = randf_range(0.4, 3)
	$RandomSpawnTimer.start()
