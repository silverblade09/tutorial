extends Node2D

@export var speed = 45
var direction = 1
@onready var ray_cast_right: RayCast2D = %RayCastRight
@onready var ray_cast_left: RayCast2D = %RayCastLeft
@onready var sprite: AnimatedSprite2D = %AnimatedSprite2D



func _process(delta: float) -> void:
	position.x += direction * speed * delta
	if ray_cast_right.is_colliding():
		direction = -1
		sprite.flip_h = true
	if ray_cast_left.is_colliding():
		direction = 1
		sprite.flip_h = false
