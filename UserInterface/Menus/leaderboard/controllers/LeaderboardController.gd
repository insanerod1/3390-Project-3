class_name LeaderboardController
extends RefCounted

var http_request: HTTPRequest

func _init(request_node: HTTPRequest) -> void:
	http_request = request_node

func get_json_response(url: String) -> String:
	print(url)
	
	if not is_instance_valid(http_request):
		print("HTTPRequest node is unavailable")
		return ""
	
	http_request.timeout = 10.0
	
	print("http node can process", http_request.can_process())
	
	var error = http_request.request(url)
	
	if error != OK:
		print("Could not start request: ", error_string(error))
		return ""
	
	var response = await http_request.request_completed
	
	print("Godot result: ", response[0])
	print("HTTP status: ", response[1])
	
	var request_result = response[0]
	var status_code = response[1]
	var body: PackedByteArray = response[3]
	
	if request_result != HTTPRequest.RESULT_SUCCESS:
		print("api returned http", status_code)
		return ""
	
	if status_code < 200 or status_code >= 300:
		print("api returned HTTP", status_code)
		return ""
		
	return body.get_string_from_utf8()

func parse_user_scores(json_text: String, user_scores: UserScoreList) -> bool:
	user_scores.scores.clear()
	
	var json = JSON.new()
	
	if json.parse(json_text) != OK:
		print("Invalid JSON: ", json.get_error_message())
		return false
	
	if not (json.data is Array):
		print("Expected an array of user scores.")
		return false
	
	var rank = 1
	
	for entry in json.data:
		var user_score = UserScore.new(
			rank,
			entry["Username"],
			int(entry["Score"])
		)
		user_scores.scores.append(user_score)
		rank += 1
	
	return true
	
