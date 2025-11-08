extends Control

@onready var button: Button = $Button

func _ready() -> void:
	button.pressed.connect ( start_game )
	
func start_game () -> void:
	get_tree().change_scene_to_file("res://gameboard.tscn")
