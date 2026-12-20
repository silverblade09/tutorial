extends Node

var time_final := 0.0
var is_running = false
var time_elapsed := 0.0
var counting = true
@export var score := 0
@onready var score_label: Label = %score_label
@onready var time_label: Label = %time_label
@onready var collision: CollisionShape2D = $timer_stop/CollisionShape2D


func _ready() -> void:
	collision.disabled = false


func _physics_process(delta: float) -> void:
	if counting:
		time_elapsed += delta
		time_label.text = "Time: " + str(time_elapsed)
	else:
		pass

func add_point():
	score += 1
	score_label.text = "Score " + str(score)


func _on_timer_stop_body_entered(player: CharacterBody2D) -> void:
	collision.disabled = true
	time_final = time_elapsed 
	counting = false
	time_label.text = "Time: " + str(time_elapsed)
