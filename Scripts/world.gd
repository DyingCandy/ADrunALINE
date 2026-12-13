extends Node2D
@onready var hitstop: Timer = $"enemy spawner/Hitstop"

func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass
func hitStop(time : float):
	if hitstop.is_stopped():
		Engine.time_scale = 0
		hitstop.start(time)

func _on_hitstop_timeout() -> void:
	Engine.time_scale = 1
