extends Area2D

#Array containing all car texture 
@export var car_textures: Array[Texture2D] = []

func ready():
	#Randomly select a car when spawned 
	if not car_textures.is_empty():
		$Sprite2D.texture = car_textures.pick_random()
