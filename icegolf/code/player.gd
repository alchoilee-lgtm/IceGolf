extends RigidBody2D

var multiplier = 0
var arrow_size = 1
var mouse_pos
var direction
var first_frame_of_pressed = true
var first_time = true
var cooldown = false
var start_pos_x = 0
var start_pos_y = 0

func _process(delta: float) -> void:
	$Pivot.global_position = global_position
	if Input.is_action_pressed("press") and cooldown == false:
		if first_frame_of_pressed:
			linear_damp = 5
			angular_damp = 15
			first_frame_of_pressed = false
		if multiplier <= 5000:
			multiplier += 80
			arrow_size += 0.1
			$Pivot/Arrow.position += Vector2.RIGHT * arrow_size
		lock_rotation = true
		$Pivot.look_at(get_global_mouse_position())
	mouse_pos = get_global_mouse_position() - global_position
	
	
	if Input.is_action_just_released("press") and first_frame_of_pressed == false:
		look_at(get_global_mouse_position())
		$Cooldown.start()
		cooldown = true
		lock_rotation = false
		linear_damp = 0.5
		first_frame_of_pressed = true
		direction = mouse_pos.normalized()
		linear_velocity = Vector2.ZERO
		apply_central_impulse(direction * multiplier)
		multiplier = 0
		arrow_size = 1
		$Pivot/Arrow.position = Vector2.ZERO


func _on_cooldown_timeout() -> void:
	cooldown = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Spike":
		get_tree().reload_current_scene()
