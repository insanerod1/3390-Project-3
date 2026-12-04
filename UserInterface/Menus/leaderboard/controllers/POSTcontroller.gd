class_name POST_controller
extends RefCounted

var player: UserScore
var http_request: HTTPRequest

func _init(user: UserScore, request: HTTPRequest) -> void:
	player = user
	http_request = request

func post_userscore(url:String) -> String:
	var payload = {
		"id": player.id,
		"username": player.username,
		"score": player.score
	}
	return await post_json_response(url, payload)

func post_json_response(url: String, payload: Dictionary) -> String:
	var result = ""

	if not is_instance_valid(http_request):
		result = "HTTPRequest node is unavailable."
		return result

	http_request.timeout = 10.0

	var headers = ["Content-Type: application/json"]
	var request_body = JSON.stringify(payload)

	var error = http_request.request(
		url,
		headers,
		HTTPClient.METHOD_POST,
		request_body
	)

	if error != OK:
		result = "Could not start request: " + error_string(error)
		return result

	var response = await http_request.request_completed
	var error_message: String = ""
	var json = JSON.new()

	if json.parse(response[3].get_string_from_utf8()) == OK:
		if json.data is Dictionary:
			error_message = str(json.data.get("error", ""))
	
	
	return error_message
