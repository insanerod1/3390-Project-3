extends Area2D

signal hit_player

var already_hit = false


func _ready():
	body_entered.connect(_on_body_entered)


func _on_body_entered(body):
	if body is CharacterBody2D and not already_hit:
		# Only count this obstacle once.
		already_hit = true
		hit_player.emit()
		queue_free()
		
