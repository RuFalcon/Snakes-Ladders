extends Control

onready var title = $VBoxContainer/Title
onready var rating_title = $VBoxContainer/HBoxContainer/TextureRect/RatingTitle
onready var vshuman_button = $VBoxContainer/HBoxContainer/VBoxContainer/VSHuman
onready var vscomputer_button = $VBoxContainer/HBoxContainer/VBoxContainer/VSComputer
onready var rating_container = $VBoxContainer/HBoxContainer/TextureRect/RatingContainer

onready var vshuman_label = $VBoxContainer/HBoxContainer/VBoxContainer/VSHuman/VSHumanLabel
onready var vscomputer_label = $VBoxContainer/HBoxContainer/VBoxContainer/VSComputer/VSComputerLabel
onready var panel = $Panel


func _ready() -> void:
	Bridge.storage.get("score", funcref(self, "_on_storage_get_completed"))
	#Bridge.advertisement.show_interstitial()
	if Bridge.platform.language == "en":
		title.text = "Jungles and Snakes"
		rating_title.text = "Rating"
		vshuman_label.text = "VS\nhuman"
		vscomputer_label.text = "VS\ncomputer"
		#vshuman_button.texture_normal = vshuman_en
		#vscomputer_button.texture_normal = vscomputer_en
	if  BackgroundMusic.playing == false:
		BackgroundMusic.play()
	var options
	match Bridge.platform.id:
		"yandex":
			options = {
				"leaderboardName": Global.leaderboard_name,
				"includeUser": true,
				"quantityAround": 10,
				"quantityTop": 10
			}
		"y8":
			options = {
				"table": Global.leaderboard_name,
				"perPage": 10,
				"page": 10
			}
	Bridge.leaderboard.get_entries(options , funcref(self, "_on_get_entries_completed"))
	Bridge.platform.send_message("game_ready")
		
func _on_storage_get_completed(success, data):
	if success:
		if data != null:
			Global.score = int(data)
		else:
			print("Data is null")


func _on_VSHuman_pressed() -> void:
	Global.vs_human = true
	$ClickSound.play()
	get_tree().change_scene("res://scenes/ColorChoice.tscn")


func _on_VSComputer_pressed() -> void:
	Global.vs_human = false
	$ClickSound.play()
	get_tree().change_scene("res://scenes/ColorChoice.tscn")

func _on_get_entries_completed(success, entries):
	print(success)
	print(entries.size())
	for i in entries.size():
		rating_container.get_child(i).text = str(entries[i].rank) + ". " + str(entries[i].name) + " - " + str(entries[i].score)


func _on_InfoButton_pressed() -> void:
	panel.show()


func _on_CloseButton_pressed() -> void:
	panel.hide()
