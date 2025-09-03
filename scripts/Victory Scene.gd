extends Control

onready var title = $Title
onready var score_text = $ScoreText
onready var button_text = $TextureButton/Label

var options

func _ready() -> void:
	Bridge.advertisement.show_interstitial()
	BackgroundMusic.stop()
	if Bridge.platform.language == "en":
		score_text.text = "+100 scores"
		button_text.text = "AGAIN"
	if Global.win_player == "Player":
		if Bridge.platform.language == "en":
			title.text = "Victory for player №1"
		if Bridge.platform.language == "ru":
			title.text = "Победа игрока №1"
	if Global.win_player == "Enemy":
		if Bridge.platform.language == "en":
			title.text = "Victory for player №2"
		if Bridge.platform.language == "ru":
			title.text = "Победа игрока №2"
	if Global.win_player == "Enemy" and Global.vs_human == false:
		score_text.hide()
	else:
		Global.score += 100
				
		match Bridge.platform.id:
			"yandex":
				options = {
					"leaderboardName": Global.leaderboard_name,
					"score": Global.score
				}
			"lagged":
				options = {
					"boardId": Global.leaderboard_name,
					"score": Global.score
				}
			"y8":
				options = {
					"table": Global.leaderboard_name,
					"points": Global.score
				}
		Bridge.leaderboard.set_score(options)
		Bridge.storage.set("score", Global.score)
		Global.game_ended = false


func _on_TextureButton_pressed() -> void:
	$ClickSound.play()
	get_tree().change_scene("res://scenes/Home.tscn")
