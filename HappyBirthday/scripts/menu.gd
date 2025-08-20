extends Control


func _on_play_button_pressed() -> void:
	var level_1_path = "res://levels/level_1.tscn"
	get_tree().call_deferred("change_scene_to_file", level_1_path)

func _on_quit_button_pressed() -> void:
	get_tree().quit(0)
