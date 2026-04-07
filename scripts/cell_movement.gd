extends Node

@onready
var S:= get_node("../../CellSettings") # import Settings as S
@onready
var Grid:= get_node("../../TileMap")
@onready
var grid_position: Vector2i = S.start_position_grid

func _input_vector() -> Vector2i:
	return Vector2i(
		int(Input.is_action_pressed("moveRight")) - int(Input.is_action_pressed("moveLeft")),
		int(Input.is_action_pressed("moveDown")) - int(Input.is_action_pressed("moveUp"))
	)

func _ready() -> void:
	$"..".position = S.start_position_global

func _input(_event) -> void:
	var input_vector: Vector2i = _input_vector()
	var destination: Vector2i = grid_position + input_vector
	
	if not Grid.get_cell_source_id(destination) == S.Cell.WALL:
		grid_position = destination
	
	
	$"..".position = \
		Vector2i(grid_position.x*S.cell_size.x, \
			grid_position.y*S.cell_size.y) \
		+ S.half_cell_size
		
	
