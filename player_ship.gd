class_name Player extends CharacterBody2D

signal died

@export var ship_speed : float = 100

var direction : Vector2 = Vector2.ZERO

func _process(_delta: float) -> void:
	update_direction()
	
	
func _physics_process(_delta: float) -> void:
	velocity=direction * ship_speed
	move_and_slide()

func update_direction() -> void:
	var x_axis = Input.get_axis("move_left", "move_right")
	direction = Vector2(x_axis, 0)
