extends Sprite2D

@export var fall_speed: float = 3.5

var init_y_pos: float = -360

func _init():
	set_process(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position.y += (fall_speed * 100) * delta
	
	# Find out how long takes to get to perfect score spot
	if global_position.y > 265.0 and not $Timer.is_stopped():
		print($Timer.wait_time - $Timer.time_left)
		$Timer.stop()

func Setup(target_x: float, target_frame: int):
	global_position = Vector2(target_x, init_y_pos)
	frame = target_frame
	set_process(true)
