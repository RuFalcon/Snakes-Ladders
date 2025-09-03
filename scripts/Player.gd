extends Area2D


var tile_size = 64
var inputs = {"ui_right": Vector2.RIGHT,
			"ui_left": Vector2.LEFT,
			"ui_up": Vector2.UP,
			"ui_down": Vector2.DOWN}
			
onready var tween = $Tween

export var speed = 3

var multiplier

var to_up = false

func _ready():
	#position = position.snapped(Vector2.ONE * tile_size)
	#position += Vector2.ONE * tile_size/2
	global_position = Vector2(142, 650)
	multiplier = 1
	
func _unhandled_input(event):
	if tween.is_active():
		return
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			move(dir)

func move(dir):
	$CollisionShape2D.disabled = false
	move_tween(dir)
	
func move_tween(dir):
	if to_up:
		multiplier *= -1
		tween.interpolate_property(self, "position",
			position, position + inputs["ui_up"] * tile_size,
			1.0/speed, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
		tween.start()
		to_up = false
	else:
		tween.interpolate_property(self, "position",
			position, position + inputs[dir] * tile_size * multiplier,
			1.0/speed, Tween.TRANS_SINE, Tween.EASE_IN_OUT)
		tween.start()


func _on_Player_area_entered(area: Area2D) -> void:
	if area.is_in_group("lifts"):
		to_up = true
