extends CollisionShape2D

func _process(delta: float) -> void:
	if !get_parent().scale.is_equal_approx(Vector2(1, 1)):
		scale = Vector2(0.85, 0.85)
