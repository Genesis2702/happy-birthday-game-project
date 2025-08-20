extends Node2D

# node variables
@onready var item_summary: Label = $"Guide/Item summary"

# normal variables
var flower_needed := 60
var flower_collected := 0
var chasen_needed := 3
var chasen_collected := 0
var present_needed := 5
var present_collected := 0
var next_level_allow = false

func add_flower() -> void:
	flower_collected += 1

func add_chasen() -> void:
	chasen_collected += 1
	
func add_present() -> void:
	present_collected += 1
	
func _process(delta: float) -> void:
	item_summary.text = "You have collected:" + "\nFlower: " + str(flower_collected) + "/" + str(flower_needed) + "\nChasen: " + str(chasen_collected) + "/" + str(chasen_needed) + "\nPresent: " + str(present_collected) + "/" + str(present_needed)   
	if flower_collected >= flower_needed and chasen_collected >= chasen_needed and present_collected >= present_needed:
		next_level_allow = true
