extends CanvasLayer

@export var heart_scene : PackedScene
@onready var end: Panel = $end

var max_hp = 40
var current_hp = 40

func _ready() -> void:
	print(current_hp)
	setup_hp()
	end.visible = false
	
func setup_hp():
	validate_hp()
	clean_current_representation()
	draw_hearts()
	
func hit():
	current_hp -= 1
	print(current_hp)
	setup_hp()
	
	
func validate_hp():
	if current_hp <= 0:
		end.visible = true
		get_tree().paused = true	
	
func clean_current_representation():
	for child in $HBoxContainer.get_children():
		child.queue_free()
		
func draw_hearts():
	for x in current_hp:
		var heart_instance = heart_scene.instantiate()
		$HBoxContainer.add_child(heart_instance)


func _on_bullet_shot() -> void:
	hit() # Replace with function body.
