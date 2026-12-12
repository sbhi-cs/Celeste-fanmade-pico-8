extends Node

var timer = 2 # 2 seconds between beat switch
var beat1 = true
var beat2 = false

func _process(delta: float) -> void:
	
	if timer > 0:
		timer -= delta
	
	if timer <= 0:
		if beat1 == false:
			beat1 = true
			beat2 = false
			print("it is now beat1")
			timer = 2
		elif beat2 == false:
			beat1 = false
			beat2 = true
			print("it is now beat 2")
			timer = 2
