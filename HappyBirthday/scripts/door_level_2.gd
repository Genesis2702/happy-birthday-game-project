extends Area2D

# node variables
@onready var level_2: Node2D = $".."

func _on_body_entered(body: Node2D) -> void:
	if level_2.next_level_allow:
		if body.is_in_group("Player"):
			var ending_path = "res://levels/ending.tscn"
			get_tree().call_deferred("change_scene_to_file", ending_path)
