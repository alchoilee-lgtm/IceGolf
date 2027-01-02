extends Camera2D

var last_cell
var current_cell
var transition = preload("res://scenes/transition.tscn")

func _ready() -> void:
	pass



func _process(delta: float) -> void:
	last_cell = current_cell
	current_cell = (Vector2(floor(Global.player_pos.x/1152.0), floor(Global.player_pos.y/1152.0)))
	if last_cell != current_cell:
		var tran_clone = transition.instantiate()
		add_child(tran_clone)
	limit_bottom = current_cell.y * 1152 + 1152
	limit_top = current_cell.y * 1152  
	limit_left = current_cell.x * 1152 
	limit_right = current_cell.x * 1152 + 1152
