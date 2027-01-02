extends ColorRect



func _ready() -> void:
	modulate.a = 0
	for i in range(5):
		modulate.a += 0.2
		await get_tree().create_timer(0.01).timeout
	await get_tree().create_timer(0.2).timeout
	for i in range(5):
		modulate.a -= 0.2
		await get_tree().create_timer(0.01).timeout
	queue_free()
