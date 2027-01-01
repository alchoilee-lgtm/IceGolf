extends CharacterBody2D

var enemy = preload("res://scenes/enemy_bullet.tscn")
var particles = preload("res://scenes/enemy_death_particles.tscn")
var speed = 100
var state = "chase"
var attack_started = false
var cooldown = "not_cooldowning"


func _physics_process(delta: float) -> void:
	if state == "chase":
		look_at(Global.player_pos)
		position -= transform.x * speed * delta
	if state == "home_in":
		look_at(Global.player_pos)
		position += transform.x * speed * delta
	
	if state == "attack" and attack_started == false and cooldown == "not_cooldowning":
		look_at(Global.player_pos)
		attack_started = true
		var enemy_clone = enemy.instantiate()
		get_parent().add_child(enemy_clone)
		enemy_clone.global_position = global_position + transform.x * 60.0
		enemy_clone.rotation = rotation
		state = "chase"
		attack_started = false
		cooldown = "cooldowning"
		$cooldown_timer.start()
	
	if position.distance_to(Global.player_pos) > 300 and position.distance_to(Global.player_pos) < 400 :
		state = "attack"
	move_and_slide()
	
	if position.distance_to(Global.player_pos) > 400:
		state = "home_in"
	
func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("player") and Global.player_mode == "shot":
		var particles_clone = particles.instantiate()
		get_parent().add_child(particles_clone)
		particles_clone.global_position = global_position
		particles_clone.emitting = true
		queue_free()



func _on_cooldown_timer_timeout() -> void:
	cooldown = "not_cooldowning"
