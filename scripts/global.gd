extends Node

var bus_idx = AudioServer.get_bus_index("Master")

var turn_finished: bool = false
var vs_human = false
var player_color
var enemy_color
var win_player
var score: int = 0
var leaderboard_name = "snakes"
var game_ended = false

func _ready():
	Bridge.game.connect("visibility_state_changed", self, "_on_visibility_state_changed")
	Bridge.advertisement.connect("interstitial_state_changed", self, "_on_interstitial_state_changed")
	Bridge.advertisement.set_minimum_delay_between_interstitial(180)
	var options

	match Bridge.platform.id:
		"vk":
			options = {
				"position": "bottom",
				"layoutType": "resize",
				"canClose": false,
			}

	Bridge.advertisement.show_banner(options)
	
func _on_visibility_state_changed(state):
	if state == "hidden":
		AudioServer.set_bus_mute(bus_idx, true)
	else:
		AudioServer.set_bus_mute(bus_idx, false)

func _on_interstitial_state_changed(state):
	if state == "opened":
		AudioServer.set_bus_mute(bus_idx, true)
	else:
		AudioServer.set_bus_mute(bus_idx, false)
