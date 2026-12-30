extends CharacterBody2D

@onready var texture = $Icon
@onready var timer = $Timer
var speed = 0
var counter = 0
var attack_mode = "idle"
var first_idle = true
var health = 2
var scene = preload("res://scenes/enemy_2.tscn")


func _physics_process(delta: float) -> void:
	if speed > 0 or speed < 100:
		position += transform.x * speed * delta
	if attack_mode == "jump":
		speed += 10
		
	if attack_mode == "idle":
		speed = 0

	move_and_slide()

	
func _process(delta: float) -> void:
	counter += delta 
	if attack_mode == "idle":
		look_at(Global.player_pos)
	if attack_mode == "idle" && counter > 1.5:
		print("jump")
		counter = 0
		attack_mode = "jump"
		
	elif attack_mode == "jump" && counter > 0.5:
		print("idle")
		counter = 0
		attack_mode = "idle"

		

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player" or "player":
		health -= 1
		if health < 1:
			queue_free()
