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
	milliseconds = int(snapped(float(totalseconds - (minutes * 60) - seconds), 0.001) * 1000)
	print(minutes, " minutes ", seconds, " seconds ", milliseconds, " milliseconds")
	# bug where timer sometimes slows down?
	# seems to happen around the 10000 terminal stuff mark
	# im gonna remove print and test in a label instead
