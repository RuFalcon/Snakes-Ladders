extends Area2D

signal finish

func _on_Finish_area_entered(area: Area2D) -> void:
	Global.win_player = area.name
	if area.is_in_group("player"):
		#emit_signal("finish")
		#Global.game_ended = true
		#yield(get_tree().create_timer(0.5), "timeout")
		get_tree().change_scene("res://scenes/Victory Scene.tscn")
