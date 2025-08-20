extends Node2D

# node variables
@onready var item_summary: Label = $"Guide/Item summary"

# normal variables
var flour_needed := 15
var flour_collected := 0
var matcha_needed := 1
var matcha_collected := 0
var strawberries_needed := 1
var strawberries_collected := 0
var next_level_allow = false

func add_flour() -> void:
	flour_collected += 1

func add_matcha() -> void:
	matcha_collected += 1
	
func add_strawberries() -> void:
	strawberries_collected += 1
	
func _process(delta: float) -> void:
	item_summary.text = "You have collected:" + "\nFlour: " + str(flour_collected) + "/" + str(flour_needed) + "\nMatcha Powder: " + str(matcha_collected) + "/" + str(matcha_needed) + "\nStrawberries: " + str(strawberries_collected) + "/" + str(strawberries_needed)   
	if flour_collected >= flour_needed and matcha_collected >= matcha_needed and strawberries_collected >= strawberries_needed:
		next_level_allow = true
