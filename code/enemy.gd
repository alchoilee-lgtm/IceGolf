extends CharacterBody2D

var particles = preload("res://scenes/enemy_death_particles.tscn")
var speed = 100
var state = "chase"
var attack_started = false
var cooldown = "not_cooldowning"
func _physics_process(delta: float) -> void:
	if state == "chase":
		look_at(Global.player_pos)
	if state == "chase":
		position += transform.x * speed * delta
	
	if state == "attack" and attack_started == false and cooldown == "not_cooldowning":
		look_at(Global.player_pos)
		attack_started = true
		while position.distance_to(Global.player_pos) < 100:
			position -= transform.x * 10 * delta
		for i in range(15):
			position -= transform.x * 700 * delta
			await get_tree().create_timer(0.01).timeout
		for i in range(13):
			position += transform.x * (float(i) * 300) * delta
			await get_tree().create_timer(0.01).timeout
		for i in range(9):
			position -= transform.x * (float(i) * 300) * delta
			await get_tree().create_timer(0.01).timeout
		state = "chase"
		attack_started = false
		cooldown = "cooldowning"
		$cooldown_timer.start()
	
	if position.distance_to(Global.player_pos) < 100:
		state = "attack"
	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("player") and Global.player_mode == "shot":
		var particles_clone = particles.instantiate()
		get_parent().add_child(particles_clone)
		particles_clone.global_position = global_position
		particles_clone.emitting = true
		queue_free()



func _on_cooldown_timer_timeout() -> void:
	cooldown = "not_cooldowning"
