class_name UserScore
extends RefCounted

var id: int
var username: String
var score: int

func _init(new_id: int, new_username: String, new_score: int) -> void:
	id = new_id
	username = new_username
	score = new_score

func _to_string() -> String:
	return "Rank: %d, Username: %s, Score: %d" % [id, username, score]
	
func set_score(input: int) -> void:
	score = input
	
func set_username(input: String) -> void:
	username = input 
