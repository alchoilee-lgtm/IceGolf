extends Camera2D

var current_cell
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	current_cell = (Vector2(floor(Global.player_pos.x/1152.0), floor(Global.player_pos.y/1152.0)))
	limit_bottom = current_cell.y * 1152 + 1152
	limit_top = current_cell.y * 1152  
	limit_left = current_cell.x * 1152 
	limit_right = current_cell.x * 1152 + 1152
