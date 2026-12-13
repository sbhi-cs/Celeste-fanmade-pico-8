extends StaticBody2D

@onready var blockpolygon = $beatblockredshape
@onready var hitbox = $beatblockredhitbox


func _process(delta: float) -> void:
	
	if Beats2.beat1:
		modulate.a = 1
		blockpolygon.modulate.a = 1
		set_collision_layer_value(1, true)
		set_collision_layer_value(2, false)
	elif Beats2.beat2:
		blockpolygon.modulate.a = 0.25
		set_collision_layer_value(1, false)
		set_collision_layer_value(2, true)
	
	if Beats2.timer < 0.5:
		scale = Vector2(0.92, 0.92)
	else:
		scale = Vector2(1, 1)
		
