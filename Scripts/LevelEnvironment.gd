extends Node2D
class_name LevelEnvironement

@export var floor: Sprite2D
@export var upperWall: Sprite2D

func init_level_env(sizex: int, sizey: int) -> void:
	floor.region_rect = Rect2(0, 0, sizex * 16, sizey * 16)
	upperWall.region_rect = Rect2(0, 0, sizex * 16, 16)
