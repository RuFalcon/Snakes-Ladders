extends Control

var active_player
onready var title = $VBoxContainer/Title
onready var grid_container = $VBoxContainer/GridContainer

export(String, FILE, "*.tscn") var NEXT_LEVEL = ""

func _ready() -> void:
	if Bridge.platform.language == "en":
		title.text = "Color of player №1"
	active_player = "player"

func _on_RedButton_pressed() -> void:
	choice_color("red_chip")
	$VBoxContainer/GridContainer/RedButton.queue_free()


func _on_GreenButton_pressed() -> void:
	choice_color("green_chip")
	$VBoxContainer/GridContainer/GreenButton.queue_free()


func _on_YellowButton_pressed() -> void:
	choice_color("yellow_chip")
	$VBoxContainer/GridContainer/YellowButton.queue_free()


func _on_BlueButton_pressed() -> void:
	choice_color("blue_chip")
	$VBoxContainer/GridContainer/BlueButton.queue_free()


func _on_PurpleButton_pressed() -> void:
	choice_color("purple_chip")
	$VBoxContainer/GridContainer/PurpleButton.queue_free()


func _on_WhiteButton_pressed() -> void:
	choice_color("white_chip")
	$VBoxContainer/GridContainer/WhiteButton.queue_free()
	
func choice_color(color: String):
	$ClickSound.play()
	if active_player == "player":
		Global.player_color = color
		active_player = "enemy"
		if Bridge.platform.language == "en":
			title.text = "Color of player №2"
		if Bridge.platform.language == "ru":
			title.text = "Цвет игрока №2"
		title.add_color_override("font_color", Color("ff0000"))
	else:
		Global.enemy_color = color
		for item in grid_container.get_children():
			item.disabled = true
		get_tree().change_scene(NEXT_LEVEL)
