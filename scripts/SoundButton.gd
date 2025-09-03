extends TextureButton


var bus_idx = AudioServer.get_bus_index("Master")
var music_on: bool = true

func _on_SoundButton_pressed() -> void:
	music_on = !music_on
	if music_on == false:
		texture_normal = load("res://sprites/sound_off_button.png")
		AudioServer.set_bus_mute(bus_idx, true)
	else:
		texture_normal = load("res://sprites/sound_on_button.png")
		AudioServer.set_bus_mute(bus_idx, false)
