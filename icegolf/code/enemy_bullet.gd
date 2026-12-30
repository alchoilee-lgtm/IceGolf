extends RigidBody2D



func _physics_process(delta: float) -> void:
	linear_velocity += transform.x * 800 * delta
