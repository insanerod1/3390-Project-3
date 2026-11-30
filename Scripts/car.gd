extends CharacterBody2D

# Speed of driving along the road.
@export var cruising_speed = 200.0
@export var max_driving_speed = 600.0
@export var acceleration = 200.0
@export var slowing_rate = 150.0
@export var braking_rate = 300.0

# Movement within the screen.
@export var steering_speed = 250.0
@export var forward_movement = 100.0
@export var backward_movement = 150.0
@export var movement_acceleration = 300.0

# Example limits for the car's center. Adjust to fit your road.
@export var left_limit = 180.0
@export var right_limit = 970.0
@export var top_limit = 120.0
@export var bottom_limit = 530.0

var driving_speed = 0.0


func _ready():
	driving_speed = cruising_speed


func _physics_process(delta):
	var target_x = 0.0

	if Input.is_action_pressed("ui_left"):
		# Brake toward cruising speed and move backward on screen.
		driving_speed = move_toward(
			driving_speed, cruising_speed, braking_rate * delta
		)
		target_x = -backward_movement

	elif Input.is_action_pressed("ui_right"):
		# Accelerate, capped at the maximum driving speed.
		driving_speed = move_toward(
			driving_speed, max_driving_speed, acceleration * delta
		)
		target_x = forward_movement

	else:
		# Releasing the keys gradually returns to cruising speed.
		driving_speed = move_toward(
			driving_speed, cruising_speed, slowing_rate * delta
		)

	# Smooth forward/backward movement within the screen.
	velocity.x = move_toward(
		velocity.x, target_x, movement_acceleration * delta
	)

	# Steer up/down between lanes.
	var steering = Input.get_axis("ui_up", "ui_down")
	velocity.y = steering * steering_speed

	move_and_slide()

	# Keep the car inside the road.
	position.x = clamp(position.x, left_limit, right_limit)
	position.y = clamp(position.y, top_limit, bottom_limit)

	# Clear horizontal movement when pushing against an edge.
	if position.x <= left_limit and velocity.x < 0:
		velocity.x = 0.0
	elif position.x >= right_limit and velocity.x > 0:
		velocity.x = 0.0
