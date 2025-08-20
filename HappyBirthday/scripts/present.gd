extends Area2D

# node variables
@onready var timer: Timer = $Timer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var player: CharacterBody2D = $"../../Player"
@onready var level_2: Node2D = $"../.."

# normal variables
var collected = false

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("collect"):
		player.global_position.x = self.global_position.x
		body.collect(true)
		animation_player.play("move_up")
		if !collected:
			audio_stream_player_2d.play()
			collected = true
			level_2.add_present()
			timer.start()

func _on_timer_timeout() -> void:
	queue_free()
