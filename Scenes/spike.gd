extends StaticBody2D

@onready var player: CharacterBody2D = $/root/game/player


func _ready() -> void:
	pass 



func _process(delta: float) -> void:
	pass



func _on_area_2d_body_entered(player: CharacterBody2D) -> void:
	player.queue_free()
