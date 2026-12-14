extends Node

var is_running = false
var time_elapsed := 0.0
@export var score := 0
@onready var score_label: Label = %score_label


func add_point():
	score += 1
	score_label.text = "Score " + str(score)
