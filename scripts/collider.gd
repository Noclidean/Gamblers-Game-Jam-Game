extends Area2D


var type
var score_priority = ["Perfect", "Really Good", "Good", "Decent"]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	type = get_parent().type
var timer: float
func sort_scores(a,b):
	return score_priority.find(a) < score_priority.find(b)
func detect_notes():
	if get_overlapping_bodies():
		var colliding_note = get_overlapping_bodies()[0]
		if Input.is_action_just_pressed(colliding_note.note_type) and Input.is_action_just_pressed(type):
			var score = get_score(colliding_note)
			Variables.add_score(score)
			print(score)
			colliding_note.queue_free()
		elif Input.is_action_just_pressed("up") or Input.is_action_just_pressed("down") or Input.is_action_just_pressed("left") or Input.is_action_just_pressed("right"):
			Variables.decrease_energy()
			colliding_note.queue_free()

func get_score(colliding_note):
	var scores = []
	for area in colliding_note.get_children():
		if area is Area2D and overlaps_area(area):
			if "score_type" in area:
				scores.append(area.score_type)
	scores.sort_custom(sort_scores)
	return scores[0]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	detect_notes()
	
