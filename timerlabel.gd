extends Label

var milliseconds
var seconds
var minutes

func _process(delta: float) -> void:
	milliseconds = Globaltimer.milliseconds
	seconds = Globaltimer.seconds
	minutes = Globaltimer.minutes

	
	text = str("Total Time: ", "%02d" % minutes, ":", "%02d" % seconds, ":", "%03d" % milliseconds)
	# PUSH THEN WRITE CODE FOR LOCAL/PER-STAGE TIMER
	
