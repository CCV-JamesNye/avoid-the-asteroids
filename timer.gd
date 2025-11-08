extends Label

@export var player : Player

var time_played : float = 0.0
@onready var game_over: Label = $"../GameOver"
@onready var final_time: Label = $"../FinalTime"
@onready var button: Button = $"../Button"

func _ready() -> void:
	button.visible = false
	game_over.visible = false
	final_time.visible = false
	player.died.connect(game_end)

func _process(delta: float) -> void:
	time_played += delta
	text = seconds2hhmmss(time_played)

func seconds2hhmmss(total_seconds: float) -> String:
	#total_seconds = 12345
	var seconds:float = fmod(total_seconds , 60.0)
	var minutes:int   =  int(total_seconds / 60.0) % 60
	var hours:  int   =  int(total_seconds / 3600.0)
	var hhmmss_string:String = "%02d:%02d:%05.2f" % [hours, minutes, seconds]
	return hhmmss_string

func game_end() -> void:
	var time = time_played
	visible = false
	game_over.visible = true
	final_time.text = seconds2hhmmss(time)
	final_time.visible = true
	button.visible = true
	
