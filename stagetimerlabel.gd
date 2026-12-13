extends Label

var localmilliseconds = 0
var localseconds = 0
var localminutes = 0
var localtimer = 0

func _process(delta: float) -> void:
	localtimer += delta
	
	# for local timer yes
	localminutes = int(localtimer / 60)
	localseconds = int(localtimer - (localminutes * 60))
	localmilliseconds = int(snapped(float(localtimer - (localminutes * 60) - localseconds), 0.001) * 1000)
	
	text = str("Stage Time: ", "%02d" % localminutes, ":", "%02d" % localseconds, ":", "%03d" % localmilliseconds)
