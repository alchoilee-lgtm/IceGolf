extends RigidBody2D

var health = 100
var speed = 200
var multiplier = 0
var arrow_size = 1
var mouse_pos
var direction
var first_frame_of_pressed = true
var first_time = true
var cooldown = false
var start_pos_x = 0
var start_pos_y = 0
var last_cell
var current_cell

func _ready():
	Global.player_mode = "normal"


func _physics_process(delta: float) -> void:
	if Global.player_mode == "shot" and linear_velocity.length() < 500:
		Global.player_mode = "normal"
	last_cell = current_cell
	current_cell = (Vector2(floor(Global.player_pos.x/1152.0), floor(Global.player_pos.y/1152.0)))
	if last_cell != current_cell:
		pass
		#linear_velocity = Vector2.ZERO
	$"Health Bar".value = health
	$"Health Bar".position = position - Vector2(35, 50)
	Global.player_pos = global_position
	$Pivot.global_position = global_position
	if Input.is_action_pressed("press") and cooldown == false:
		$Pivot/Arrow.visible = true
		Global.player_mode = "preparing"
		if first_frame_of_pressed:
			linear_damp = 5
			angular_damp = 15
			first_frame_of_pressed = false
		if multiplier <= 2500:
			multiplier += 50
			arrow_size += 0.05
			$Pivot/Arrow.position += Vector2.RIGHT * arrow_size
		lock_rotation = true
		$Pivot.look_at(get_global_mouse_position())
	mouse_pos = get_global_mouse_position() - global_position
	
	
	if Input.is_action_just_released("press") and first_frame_of_pressed == false:
		Global.player_mode = "shot"
		$Pivot/Arrow.visible = false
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
		$Pivot/Arrow.position = Vector2(100, 0)
	
	if Global.player_mode == "normal" and linear_velocity.length() < 300:
		if Input.is_action_pressed("up"):
			linear_velocity.y -= speed * delta
		if Input.is_action_pressed("down"):
			linear_velocity.y += speed * delta
		if Input.is_action_pressed("left"):
			linear_velocity.x -= speed * delta
		if Input.is_action_pressed("right"):
			linear_velocity.x += speed * delta
	if Global.player_mode == "shot":
		rotation_degrees += 5
	else: 
		look_at(get_global_mouse_position())

func _on_cooldown_timeout() -> void:
	cooldown = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Spike":
		get_tree().reload_current_scene()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy") and not Global.player_mode == "shot":
		health -= 10
