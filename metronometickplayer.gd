extends AudioStreamPlayer

var timer = 0.5
var beats = 0

func _process(delta: float) -> void:
		
	if timer > 0:
		timer -= delta
	
	if timer <= 0:
		if beats % 4 == 0:
			pitch_scale = 1.25
		else:
			pitch_scale = 0.95
		play()
		timer = 0.5 + timer
		beats += 1
