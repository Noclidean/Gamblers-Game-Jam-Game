extends RigidBody2D

@export var acceleration_speed = 20
@export var correction_speed = 50
@export var turn_ammount = 5
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.

func move():
	var mouse_pos = get_global_mouse_position()
	var direction = global_transform.origin.direction_to(mouse_pos)
	var distance = global_transform.origin.distance_to(mouse_pos)
	apply_torque(linear_velocity.x * turn_ammount)
	if rotation_degrees < -1:
		apply_torque((100 * correction_speed))
	elif rotation_degrees > 1:
		apply_torque((-100 * correction_speed))
	linear_velocity = direction * distance * acceleration_speed
	
func _physics_process(delta: float) -> void:
	move()
	
func _process(delta: float) -> void:
	pass
