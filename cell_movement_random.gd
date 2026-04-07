extends Node

@onready var S := get_node("../../CellSettings")  # import Settings as S
@onready var Grid := get_node("../../TileMap")

var grid_position: Vector2i

const DIRS := [
	Vector2i.LEFT,
	Vector2i.RIGHT,
	Vector2i.UP,
	Vector2i.DOWN
]

func _ready() -> void:
	grid_position = S.start_position_grid
	$"..".position = S.start_position_global
	
	var timer := Timer.new()
	timer.wait_time = 0.5 # 2 times per second
	timer.timeout.connect(_step)
	timer.autostart = true
	add_child(timer)

func _step() -> void:
	var dir: Vector2i = DIRS.pick_random()
	var destination := grid_position + dir

	if Grid.get_cell_source_id(destination) != S.Cell.WALL:
		grid_position = destination
		$"..".position = \
			Vector2i(
				grid_position.x * S.cell_size.x,
				grid_position.y * S.cell_size.y
			) + S.half_cell_size