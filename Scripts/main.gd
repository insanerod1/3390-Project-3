extends Node2D

# Array containing all possible obstacle scenes.
@export var obstacle_scenes: Array[PackedScene] = []

# points earned per second
@export var points_per_second: int = 10

#keep track of elapsed time
var score_timer: float = 0.0

# Centers of the five lanes.
@export var lane_positions: Array[float] = [
	105.0,
	223.0,
	331.0,
	440.5,
	550.0
]

# Seconds between obstacle spawns.
@export var minimum_delay = 3.0
@export var maximum_delay = 5.0
@export var spawn_margin = 200.0

var lives = 5
var game_over = false
var spawn_countdown = 2.0

@onready var car = $Car
@onready var road = $Parallax2D
@onready var obstacles = $Obstacles
@onready var lives_label = $HUD/LivesLabel
@onready var pause_menu: Control=$HUD/PauseMenu
@onready var score_label = $HUD/ScoreLabel

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause") and not game_over:
		pause_menu.open_menu()
		get_viewport().set_input_as_handled()

func _ready():
	Global.death_obstacle = ""
	Global.score = 0
	score_timer = 0.0
	
	update_stars()
	update_score()
	



func _process(delta):
	# Stop moving and spawning obstacles after losing all lives.
	if game_over:
		return
		
	if not get_tree().paused and not pause_menu.visible:
		increase_score(delta)
		

	# Match the road to the car's driving speed.
	road.autoscroll = Vector2(-car.driving_speed, 0.0)

	for obstacle in obstacles.get_children():
		obstacle.position.x -= car.driving_speed * delta

		# Remove obstacles after they leave the screen.
		if obstacle.position.x < -spawn_margin:
			obstacle.queue_free()

	# Count down to the next obstacle.
	spawn_countdown -= delta

	if spawn_countdown <= 0.0:
		spawn_obstacle()
		spawn_countdown = randf_range(
			minimum_delay, maximum_delay
		)


func spawn_obstacle():
	if obstacle_scenes.is_empty() or lane_positions.is_empty():
		return

	# Randomly select an obstacle.
	var selected_scene = obstacle_scenes.pick_random()
	var obstacle = selected_scene.instantiate()

	# Get the obstacle's name.
	var obstacle_name = selected_scene.resource_path.get_file().get_basename()

	# Connect the collision signal.
	obstacle.hit_player.connect(lose_life.bind(obstacle_name))

	obstacles.add_child(obstacle)

	# Spawn in a random lane.
	obstacle.position = Vector2(
		get_viewport_rect().size.x + spawn_margin,
		lane_positions.pick_random()
	)

	print("Spawned obstacle: ", obstacle_name)
	
	


func update_stars():
	# Replace a filled star with an empty star for each lost life.
	lives_label.text = "★".repeat(lives) + "☆".repeat(5 - lives)


func lose_life(obstacle_name: String):
	if game_over:
		return
		
	lives -= 1
	update_stars()
 	
	if lives == 0:
		game_over = true
		
		#save obstacle that killed player
		Global.death_obstacle = obstacle_name
		
		 # Print for testing.
		print("Player died to: ", Global.death_obstacle)
		lives_label.text = "☆☆☆☆☆  GAME OVER"

		
		# Stop the road and the car
		road.autoscroll = Vector2.ZERO
		car.velocity = Vector2.ZERO
		car.set_physics_process(false)
		
		var gameover = preload("res://UserInterface/Menus/GameOver.tscn").instantiate()
		
		$HUD.add_child(gameover)
		gameover.show()
		
		await get_tree().create_timer(5.0).timeout
		
		
		get_tree().change_scene_to_file("res://UserInterface/Menus/leaderboard.tscn")

func increase_score(delta):
	#keep track of elapsed gameplay time
	score_timer += delta
	
	#points for every completed second
	while score_timer >= 1.0:
		Global.score += points_per_second
		score_timer -= 1.0
		update_score()

func update_score():
	#display current score
	score_label.text = "Score: " + str(Global.score)
	
