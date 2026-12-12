extends Node

var totalseconds = 0
var minutes = 0
var seconds = 0
var milliseconds = 0

func _process(delta: float) -> void:
	totalseconds += delta
	print(totalseconds)
	
	minutes = int(totalseconds / 60)
	seconds = int(totalseconds - (minutes * 60))
	milliseconds = float(totalseconds - (minutes * 60) - seconds)
	print(minutes, " minutes ", seconds, " seconds ", snapped(milliseconds, 0.01), " milliseconds")
	# slows down after 65 seconds for some reason?
	# fix tomorrow
