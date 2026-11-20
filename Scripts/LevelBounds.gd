extends Node2D
class_name LevelBounds

@export var floor: Sprite2D
@export var topWall: Sprite2D
@export var topRightCorner: Sprite2D
@export var leftWall: Sprite2D
@export var bottomLeftCorner: Sprite2D
@export var rightWall: Sprite2D
@export var bottomRightCorner: Sprite2D
@export var bottomWall: Sprite2D

func init_level_bounds(sizex: int, sizey: int) -> void:
	floor.region_rect = Rect2(0, 0, sizex * 16, sizey * 16)
	topWall.region_rect = Rect2(0, 0, sizex * 16, 16)
	topRightCorner.position = LevelInfo.get_cell_world_position(sizex, -1)
	leftWall.region_rect = Rect2(0, 0, 16, sizey * 16)
	bottomLeftCorner.position = LevelInfo.get_cell_world_position(-1, sizey)
	rightWall.position = LevelInfo.get_cell_world_position(sizex, 0)
	rightWall.region_rect = Rect2(0, 0, 16, sizey * 16)
	bottomRightCorner.position = LevelInfo.get_cell_world_position(sizex, sizey)
	bottomWall.position = LevelInfo.get_cell_world_position(0, sizey)
	bottomWall.region_rect = Rect2(0, 0, 16 * sizex, 16)
