extends Control

var deathobstacle = Global.death_obstacle

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var controller = DeathCommentController.new($HTTPRequest)

	var deathcomment = await controller.get_json_response("http://127.0.0.1:8080/comments/death?obstacle=", deathobstacle)
	
	if deathcomment.is_empty():
		deathcomment = "NO WAY YOU DIED"
	
	$PanelContainer/VBoxContainer/PanelContainer/Comment.text = deathcomment
