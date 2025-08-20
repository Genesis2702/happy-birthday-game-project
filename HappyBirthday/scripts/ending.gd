extends Node2D

# node variables
@onready var animation_player_label: AnimationPlayer = $CanvasLayer/Label/AnimationPlayer
@onready var animation_player_cake: AnimationPlayer = $"CanvasLayer/Birthday Cake/AnimationPlayer"
@onready var animation_player_press: AnimationPlayer = $"CanvasLayer/Press Any/AnimationPlayer"
@onready var animation_player_wish: AnimationPlayer = $CanvasLayer/Wish/AnimationPlayer

# normal variables
var can_change_scene := false

func _ready() -> void:
	animation_player_label.play("fade_in")

func _on_label_fade_in_finished(anim_name: StringName) -> void:
	if anim_name == "fade_in":
		animation_player_label.play("fade_out")

func _on_label_fade_out_finished(anim_name: StringName) -> void:
	if anim_name == "fade_out":
		animation_player_cake.play("fade_in")

func _on_cake_fade_in_finished(anim_name: StringName) -> void:
	if anim_name == "fade_in":
		animation_player_press.play("fade_in")
		animation_player_wish.play("fade_in")
	
func _on_menu_fade_in(anim_name: StringName) -> void:
	if anim_name == "fade_in":
		can_change_scene = true
			
func _input(event: InputEvent) -> void:
	if can_change_scene and event.is_pressed():
		get_tree().change_scene_to_file("res://levels/menu.tscn")
