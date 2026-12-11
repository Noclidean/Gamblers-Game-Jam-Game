extends Node2D

@export var timer: float = 1
var note = preload("res://scenes/note.tscn")
@export var type: String
@export var speed: float
@export var texture: Texture2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func spawn_note(type: String, speed: float, texture: Texture2D):
	var new_note = note.instantiate()
	new_note.note_type = type
	new_note.speed = speed
	new_note.texture = texture
	add_child(new_note)
	new_note.global_position = global_position
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if timer >= 5:
		timer = 0
		spawn_note(type, speed, texture)
	timer += delta
