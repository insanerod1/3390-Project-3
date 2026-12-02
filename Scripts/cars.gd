extends Area2D

signal hit_player

var already_hit = false

@export var car_textures: Array[Texture2D] = []


func _ready():
	# Randomly select a car texture.
	if not car_textures.is_empty():
		$Sprite2D.texture = car_textures.pick_random()

	# Connect the collision signal.
	body_entered.connect(_on_body_entered)


func _on_body_entered(body):
	if body is CharacterBody2D and not already_hit:
		# Only count this obstacle once.
		already_hit = true
		hit_player.emit()
		queue_free()
		
