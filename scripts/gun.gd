extends Node2D

const bullet = preload("res://scenes/bullet.tscn")
@onready var marker: Marker2D = $Marker2D

func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	
	rotation_degrees = wrap(rotation_degrees, 0, 360)
	if rotation_degrees > 90 and rotation_degrees < 270:
		scale.y = -0.6
	else:
		scale.y = 0.6
		
	if Input.is_action_just_pressed("shoot"):
		var bullet_instance = bullet.instantiate()
		bullet_instance.shot.connect(get_node("../../CanvasLayer2")._on_bullet_shot)
		get_tree().root.add_child(bullet_instance)
		bullet_instance.global_position = marker.global_position
		bullet_instance.rotation = rotation
	
