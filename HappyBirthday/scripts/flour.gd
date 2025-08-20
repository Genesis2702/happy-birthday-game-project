extends Area2D

# node variables
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var timer: Timer = $Timer
@onready var level_1: Node2D = $"../.."

# normal variables
var sound_played = false

func _on_body_entered(body: Node2D) -> void:
	level_1.add_flour()
	if !sound_played:
		audio_stream_player_2d.play()
		sound_played = true
	timer.start()
	
func _on_timer_timeout() -> void:
	queue_free()
