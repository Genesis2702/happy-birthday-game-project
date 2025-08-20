extends Area2D

# node variables
@onready var level_1: Node2D = $".."

func _on_body_entered(body: Node2D) -> void:
	if level_1.next_level_allow:
		if body.is_in_group("Player"):
			var next_level_path = "res://levels/level_2.tscn"
			get_tree().call_deferred("change_scene_to_file", next_level_path)
