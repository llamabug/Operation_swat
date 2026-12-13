extends CharacterBody2D

@export var speed = 70
var screensize

func _ready():
	screensize = get_viewport_rect().size

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down",)
	velocity = input_direction * speed
	
func _physics_process(delta):
	get_input()
	move_and_slide()
	position += velocity * delta
	position.x = clamp(position.x, -screensize.x / 8, screensize.x / 8)
	position.y = clamp(position.y, -screensize.y / 7.8, screensize.y / 7.8)
	
	
	var mouse_x = get_global_mouse_position().x
	if (mouse_x < global_position.x):
		$sprite.flip_h = true
	else:
		$sprite.flip_h = false
		


func _on_enemy_hit() -> void:
	global_position = Vector2(-102, 6)
