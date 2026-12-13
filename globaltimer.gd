extends Node

var totalseconds = 0
var minutes = 0
var seconds = 0
var milliseconds = 0

func _process(delta: float) -> void:
	if Global.timerstart == true:
		totalseconds += delta
	
		minutes = int(totalseconds / 60)
		seconds = int(totalseconds - (minutes * 60))
		milliseconds = int(snapped(float(totalseconds - (minutes * 60) - seconds), 0.001) * 1000)
