class_name Asteroid extends CharacterBody2D

@export var fall_speed : float = 50
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	velocity = Vector2.DOWN * fall_speed
	animation_player.speed_scale = 100/velocity.y

func _physics_process(_delta: float) -> void:
	move_and_slide()
	if global_position.y >= 700:
		global_position.y = -50
