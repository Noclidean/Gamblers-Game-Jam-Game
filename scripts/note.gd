class_name Note
extends AnimatableBody2D

@export var texture: Texture2D = preload("res://textures/notexture.png")
@export var speed = 50.0
@export var note_type: String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%NoteTexture.texture = texture


func _physics_process(delta: float) -> void:
	global_position.y += speed * delta
