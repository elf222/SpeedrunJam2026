extends Node

static var cell_size:= Vector2i(64, 20)
@warning_ignore("integer_division")
static var half_cell_size:= cell_size/2

static var start_position_grid: = Vector2i(2, 1)
static var start_position_global: = \
				Vector2i(start_position_grid.x*cell_size.x, \
					start_position_grid.y*cell_size.y)\
				+ half_cell_size

enum Cell {
	BLANK = 1,
	WALL = 2,
}
