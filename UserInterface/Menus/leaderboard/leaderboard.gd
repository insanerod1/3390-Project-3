extends Control

@export var API_URL: String = "http://localhost:8080/leaderboard"
@export var http_request: HTTPRequest
var status


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#set_status("loading leaderboard.....")
	
	#var result = await fetch_leaderboard()
	
