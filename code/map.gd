extends Node2D

var room = preload("res://scenes/room_1.tscn")
var room_size = 1152


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position.x = room_size / 2 - room_size * 4
	position.y = room_size / 2 - room_size * 4
	for r in range(10):
		for i in range(10):
			var room_clone = room.instantiate()
			add_child.call_deferred(room_clone)
			room_clone.position = position
			position.x += room_size
		position.x = room_size / 2 - room_size * 4
		position.y += room_size

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
