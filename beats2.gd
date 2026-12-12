extends Node

var timer = 0.5 
# 2 seconds between beat switch
# we start it at 0.5 so it lines up with the beatblocks and metronome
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
			timer = 2+timer # this takes into account the extra timer of the timer
		elif beat2 == false:
			beat1 = false
			beat2 = true
			print("it is now beat 2")
			timer = 2+timer # this too
