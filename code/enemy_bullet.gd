extends RigidBody2D



func _physics_process(delta: float) -> void:
	linear_velocity += transform.x * 800 * delta


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy") or body.is_in_group("player") or body.is_in_group("wall"):
		queue_free()
