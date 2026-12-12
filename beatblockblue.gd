extends StaticBody2D

@onready var blockpolygon = $beatblockblueshape
@onready var hitbox = $beatblockbluehitbox
func _process(delta: float) -> void:
	
	if Beats2.beat1:
		blockpolygon.modulate.a = 0.4
		set_collision_layer_value(1, false)
		set_collision_layer_value(8, true)
	elif Beats2.beat2:
		blockpolygon.modulate.a = 1
		set_collision_layer_value(1, true)
		set_collision_layer_value(8, false)
	
	if Beats2.timer < 0.5:
		scale = Vector2(0.92, 0.92)
	else:
		scale = Vector2(1, 1)
