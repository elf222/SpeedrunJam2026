extends TileMapLayer

@onready
var S:= get_node("../CellSettings") # import Settings as S
@onready
var Player:= get_node("../Player") # import Player

func fill_empty_with_blanks(center_tile: Vector2i, x_spread:int = 5, y_spread:int = 10):
	x_spread = abs(x_spread)
	y_spread = abs(y_spread)
	
	for i in range(-x_spread, x_spread+1):
		for j in range (-y_spread, y_spread+1):
			if $".".get_cell_source_id(center_tile+ Vector2i(i, j)) == -1:
				$".".set_cell(center_tile + Vector2i(i, j), S.Cell.BLANK, Vector2i(0, 0))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var camera_position: Vector2i = Vector2i(Player.get_node("Movement").grid_position)
	
	fill_empty_with_blanks(camera_position)
