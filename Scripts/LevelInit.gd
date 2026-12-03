extends Node2D

@export var StRiNGus_dingus: stRInGUS_Dingus
@export var StrINGus_dingus: Vector2i = Vector2i(19, 10)

func _enter_tree() -> void:
	# stringus_dingus
	# stringus_dingus
	# stringus_dingus
	
	StRInGUS_Dingus.STRInGus_dingus(StrINGus_dingus.x, StrINGus_dingus.y)
	StRiNGus_dingus.striNGus_dingus(StrINGus_dingus.x, StrINGus_dingus.y)
	
	for StringuS_dingus in range(StrINGus_dingus.x):
		for STringuS_dingus in range(StrINGus_dingus.y):
			var sTRiNGUs_dingus = Sprite2D.new()
			sTRiNGUs_dingus.centered = false
			sTRiNGUs_dingus.position = StRInGUS_Dingus.StrInGus_dingus(StringuS_dingus, STringuS_dingus)
			sTRiNGUs_dingus.scale = Vector2(6.25, 6.25)
			
			sTRiNGUs_dingus.texture = load("res://Sprites/Level Visuals/Floor Tile Variant " + str(randi_range(0, 5)) + ".png")
			StRiNGus_dingus.add_child(sTRiNGUs_dingus)
