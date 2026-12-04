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


	if response[0] != HTTPRequest.RESULT_SUCCESS:
		result = "Network request failed: " + str(response[0])
		return result

	return result
