extends Node2D

@export var type: String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if type == "up":
		%texture.texture = preload("res://textures/up note outline.png")
	elif type == "down":
		%texture.texture = preload("res://textures/down note outline.png")
	elif type == "left":
		%texture.texture = preload("res://textures/left note outline.png")
	elif type == "right":
		%texture.texture = preload("res://textures/right note outline.png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
