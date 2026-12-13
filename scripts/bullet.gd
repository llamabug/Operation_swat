extends Node2D

const speed: int = 300

var enemy = null

signal shot

func _process(delta: float) -> void:
	position += transform.x * speed * delta

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()





func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "Area2D2":
		print("bye")
		emit_signal("shot")
		queue_free()
