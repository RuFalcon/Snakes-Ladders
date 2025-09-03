extends Node2D


onready var player = $Player
onready var dice_button = $Control/DiceButton
onready var enemy = $Enemy

onready var dice_image = $Control/DiceImage

export(Texture) var dice_1
export(Texture) var dice_2
export(Texture) var dice_3
export(Texture) var dice_4
export(Texture) var dice_5
export(Texture) var dice_6

onready var tween = get_node("Tween")

var active_player

onready var title = $Control/Title

export(Texture) var button_normal_texture_en
export(Texture) var button_disabled_texture_en

var player_turn = false
var enemy_turn = false

onready var dice_buttob_label = $Control/DiceButton/DiceButtonLabel

func _ready():
	if Bridge.platform.language == "en":
		title.text = "Player 1's turn"
		dice_buttob_label.text = "ROLL"
	active_player = player
	choice_colors()

func _on_DiceButton_pressed() -> void:
	dice_button.hide()
	$sounds/ClickSound.play()
	player_turn()
	
		
func player_turn():
	Global.turn_finished = false
	enemy_turn = false
	player_turn = true
	$sounds/DiceSound.play()
	randomize()
	var random_move = (randi() % 6) + 1
	#var random_move = 4
	print(int(random_move))
	show_dice(int(random_move))
	for i in int(random_move):
		$sounds/WalkSound.play()
		active_player.move("ui_right")
		if i == int(random_move) - 1:
			Global.turn_finished = true
		yield(get_tree().create_timer(1), "timeout")
		#if Global.game_ended == true:
			#finish_panel.show()
			#get_tree().change_scene("res://scenes/Victory Scene.tscn")
	$sounds/WalkSound.stop()
	player_turn = false
	second_player_move()
	
func enemy_turn():
	#dice_button.show()
	enemy_turn = true
	yield(get_tree().create_timer(1), "timeout")
	Global.turn_finished = false
	$sounds/DiceSound.play()
	randomize()
	var random_move = (randi() % 6) + 1
	#var random_move = 4
	print(int(random_move))
	show_dice(int(random_move))
	for i in int(random_move):
		$sounds/WalkSound.play()
		enemy.move("ui_right")
		if i == int(random_move) - 1:
			Global.turn_finished = true
		yield(get_tree().create_timer(1), "timeout")
	$sounds/WalkSound.stop()
	yield(get_tree().create_timer(1), "timeout")
	#dice_button.disabled = false
	if Global.turn_finished == true:
		dice_button.show()
		#enabled_dice_button()
	if Bridge.platform.language == "en":
		title.text = "Player 1's turn"
	if Bridge.platform.language == "ru":
		title.text = "Ход игрока №1"
		
func second_player_move():
	if Global.game_ended == false and Global.turn_finished == true:
		if Global.vs_human == false:
			#disabled_dice_button()
			enemy_turn()
			if Bridge.platform.language == "en":
				title.text = "Player 2's turn"
			if Bridge.platform.language == "ru":
				title.text = "Ход игрока №2"
		else:
			#dice_button.disabled = false
			dice_button.show()
			if active_player == player:
				active_player = enemy
				if Bridge.platform.language == "en":
					title.text = "Player 2's turn"
				if Bridge.platform.language == "ru":
					title.text = "Ход игрока №2"
			else:
				active_player = player
				if Bridge.platform.language == "en":
					title.text = "Player 1's turn"
				if Bridge.platform.language == "ru":
					title.text = "Ход игрока №1"


func _on_Ladder_ladder_animation() -> void:
	print("ladder")
	Global.turn_finished = false
	dice_button.hide()
	#disabled_dice_button()


func _on_Ladder_ladder_animation_completed() -> void:
	print("ladder completed")
	Global.turn_finished = true
	if player_turn == false and enemy_turn == false:
		second_player_move()
	else:
		dice_button.show()
		#enabled_dice_button()
	#dice_button.disabled = false
	#player.get_node("CollisionShape2D").set_deferred("disabled", false)

func extra_turn():
	var extra = randi()%2
	print(extra)
	if extra == 0:
		print("extra_turn")
		player_turn()


func _on_Snake_snake_animation() -> void:
	Global.turn_finished = false
	dice_button.hide()
	#disabled_dice_button()
	#player.get_node("Sprite").visible = false


func _on_Snake_snake_animation_completed() -> void:
	Global.turn_finished = true
	if player_turn == false and enemy_turn == false:
		second_player_move()
	else:
		dice_button.show()
		#enabled_dice_button()
	#player.get_node("Sprite").visible = true
	#player.get_node("CollisionShape2D").set_deferred("disabled", false)


func show_dice(random_num):
	var random_dice
	if random_num == 1:
		random_dice = dice_1
	if random_num == 2:
		random_dice = dice_2
	if random_num == 3:
		random_dice = dice_3
	if random_num == 4:
		random_dice = dice_4
	if random_num == 5:
		random_dice = dice_5
	if random_num == 6:
		random_dice = dice_6
	dice_image.texture = random_dice
	tween.interpolate_property(dice_image, "rect_scale",
			Vector2(0, 0), Vector2(1, 1), 1,
			Tween.TRANS_EXPO, Tween.EASE_IN_OUT)
	tween.start()

func choice_colors():
	player.get_node("Sprite").texture = load("res://sprites/%s.png" % Global.player_color)
	enemy.get_node("Sprite").texture = load("res://sprites/%s.png" % Global.enemy_color)


func _on_Finish_finish() -> void:
	Global.game_ended = true
	#yield(get_tree().create_timer(0.5), "timeout")
	#get_tree().change_scene("res://scenes/Victory Scene.tscn")


func _on_Button_pressed() -> void:
	get_tree().change_scene("res://scenes/Victory Scene.tscn")


func disabled_dice_button():
	dice_button.disabled = true
	if Bridge.platform.language == "en":
		dice_buttob_label.text = "ENEMY\nTURN"
	if Bridge.platform.language == "ru":
		dice_buttob_label.text = "ХОД\nПРОТИВНИКА"
		
func enabled_dice_button():
	dice_button.disabled = false
	if Bridge.platform.language == "en":
		dice_buttob_label.text = "ROLL"
	if Bridge.platform.language == "ru":
		dice_buttob_label.text = "БРОСИТЬ\nКУБИК"
