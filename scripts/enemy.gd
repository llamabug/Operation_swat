extends CharacterBody2D

var speed = 25
var player = null

signal hit


func _physics_process(delta: float) -> void:
	velocity = Vector2.ZERO
	if player:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
	move_and_slide()
	speed += delta * 5


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "player":
		print("enter")
		player = body

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player:
		print("exit")
		player = null


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body == player:
		print("hi")
		emit_signal("hit")
		global_position = Vector2(104, 8)
		speed = 25
