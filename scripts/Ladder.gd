extends Area2D


export var target_position: Vector2
export var multiplier: int = -1
onready var tween = $Tween
export var animation_time: float = 1.5

signal ladder_animation
signal ladder_animation_completed

export(int) var ladder_number


func _on_Ladder_area_entered(area: Area2D) -> void:
	if Global.turn_finished == true and area.is_in_group("player"):
		$LadderSound.play()
		emit_signal("ladder_animation")
		print("Ladder #" + str(ladder_number))
		area.get_node("CollisionShape2D").set_deferred("disabled", true)
		yield(get_tree().create_timer(1), "timeout")
		tween.interpolate_property(area, "position",
			area.position, target_position,
			animation_time, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
		tween.start()
		area.multiplier *= multiplier
		#yield(get_tree().create_timer(1), "timeout")
		yield(tween, "tween_completed")
		emit_signal("ladder_animation_completed")
		area.get_node("CollisionShape2D").set_deferred("disabled", false)
		$LadderSound.stop()
		
