extends CharacterBody2D

var steering_speed = 250.0

func _physics_process(_delta):
	var direction = Input.get_axis("ui_up", "ui_down")
	velocity.x = 0
	velocity.y = direction * steering_speed
	move_and_slide()
	
	position.y = clamp(position.y, 100.0, 550.0)
