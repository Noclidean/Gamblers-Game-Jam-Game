extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signals.Miss.connect(on_miss)


func on_miss():
	play()
