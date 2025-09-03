extends TextureButton

var is_paused: bool = false
onready var title = $"../../Control/Title"
var temp_text: String

func _on_PauseButton_pressed() -> void:
	is_paused = !is_paused
	get_tree().paused = is_paused
	if is_paused == true:
		temp_text = title.text
		if Bridge.platform.language == "en":
			title.text = "PAUSE"
		if Bridge.platform.language == "ru":
			title.text = "ПАУЗА"
		texture_normal = load("res://sprites/play_button.png")
	else:
		title.text = temp_text
		texture_normal = load("res://sprites/pause_button.png")
