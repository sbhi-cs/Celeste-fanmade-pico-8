# READ LINE 50 WHEN STARTING TOMORROW/TODAY
extends CharacterBody2D

@onready var polygonchild = get_node("Polygon2D")

var SPEED = 200.0
var jumpvelocity = -375.0
var dashspeed = 500
var is_dashing = false
var dashcount = 0
var dashdirection = Vector2(0, 0) # TURN ALL DASH RELATED VARIABLES INTO A STRUCT MAYBE
var gravitymult = 0
var timer = 0
var wallchecktimer = 0
var groundtimer = 0.05
var coyotestate = false
var coyoteframes = 0.12
var previousframeonground = true
var wallcheck = false
var bubblestate = false #for bubble work on this after making the bubble
var inbubbletimer = 0
var bubbletimer = 0
var bubbletimer2 = 0
var walljumptimer = 0
var walljumped = false
var landsquishstate = false
var jumpsquishstate = false
var freezeframetimer = 0
var frametween

signal changescreen

func _ready():
	Eventbus.resetdash.connect(_on_dashcrystal_collected)
	Eventbus.enterbubble.connect(_on_bubble_entered)
	Eventbus.bubbledash.connect(_on_bubbledash)

func _physics_process(delta: float) -> void:
	if timer <= 0 && is_dashing == true:
		is_dashing = false # resets dash state to false when timer for physics ignore runs out
		if !is_on_floor():
			velocity.y = -100 # perfect number where you can't use spacebar to jump after a dash to gain height
	
	# Add the gravity.
	if not is_on_floor() && is_dashing == false: # we want to ignore physics if character is dashing
		if wallcheck == true && velocity.y > 30:
			velocity.y = 80
		elif abs(velocity.y) <= 20:
			gravitymult = 0.8
			velocity.y += get_gravity().y * gravitymult * delta
		elif Input.is_action_pressed("ui_up") && velocity.y < 0:
			gravitymult = 0.8
			velocity.y += get_gravity().y * gravitymult * delta
		else:
			if gravitymult < 1.3:
				gravitymult += 0.1
			velocity.y += get_gravity().y * gravitymult * delta
	
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction && is_dashing == false && wallchecktimer <= 0:
		velocity.x = direction * SPEED
	else:
		velocity.x *= 0.8
	# add player direction for dash, and then start level making!!!
		
		# Handle jump.
	if Input.is_action_pressed("ui_up") && (is_on_floor() || coyotestate == true || is_on_wall()) && !walljumped:
		if is_on_wall()  && walljumptimer <= 0 && !walljumped:
			velocity.x = (850 * get_wall_normal().x)
			wallchecktimer = 0.28
			walljumptimer = 0.24
			walljumped = true
			if Input.is_action_pressed("ui_right") || Input.is_action_pressed("ui_left"):
				wallchecktimer = 0.45
				velocity.x *= 1.35
		walljumped = true	
		velocity.y = jumpvelocity
		if coyotestate == true:
			velocity.y *= 0.9
	
	if !Input.is_action_pressed("ui_up"):
		walljumped = false
	
	if walljumptimer > 0:
		walljumptimer -= delta
	
	# wall physics
	if is_on_wall():
		if Input.is_action_pressed("ui_right") || Input.is_action_pressed("ui_left"):
			wallcheck = true
		else:
			wallcheck = false
	else:
		wallcheck = false
	if wallchecktimer > 0:
		wallchecktimer -= delta
		
	if global_position.x > 960:
		changescreen.emit()
	elif global_position.x < 15:
		global_position.x = 15
	if global_position.y > 555:
		Global.deaths += 1
		global_position = Vector2(48 , 400)
	elif global_position.y < 15:
		global_position.y = 15
		
	if previousframeonground == true && !is_on_floor() && velocity.y >= 0:
		coyotestate = true
	if coyotestate == true:
		coyoteframes -= delta
	if coyoteframes <= 0:
		coyotestate = false
		coyoteframes = 0.12
		
	# Following code makes character squish/compress
	# Squishes vertically when landing, horizontally when jumping
	# The faster it goes horizontally, the more it also squishes vertically
	if is_on_floor() && (previousframeonground == false || Input.is_action_pressed("ui_down")):
		landsquishstate = true
	elif !is_on_floor() && coyotestate == false && velocity.y <= 0:
		jumpsquishstate = true
	
	if landsquishstate == true:
		if(!is_on_floor):
			landsquishstate = false
		scale = scale.lerp(Vector2(1.5, 0.85), 0.7)
		global_position.y += 12
		if scale.is_equal_approx(Vector2(1.5, 0.85)):
			landsquishstate = false
	elif jumpsquishstate == true:
		if velocity.y >= 0:
			scale = scale.lerp(Vector2(1.02, 0.98), 0.15)
			velocity.y += 0.1
		else:
			scale = scale.lerp(Vector2(0.9, 1.35), 0.3)
		if scale.is_equal_approx(Vector2(0.9, 1.35)) || scale.is_equal_approx(Vector2(1.05, 0.95)):
			jumpsquishstate = false
	elif landsquishstate == false && (jumpsquishstate == false || velocity.y <= 0) && (scale.y != 1 || scale.x != 1):
		scale = scale.lerp(Vector2(1, 1), 0.25)
	
	# For vertical squish depending on faster horizontal
	if !is_on_floor():
		scale.y *= abs(1- (velocity.x*0.0001)) # idk the number felt right lol
		
		
	previousframeonground = is_on_floor() # fix bug where you can't jump during coyote frames
	
	
	
	if bubbletimer <= 0 && bubbletimer2 > 0:
		dashcount = 0
	
	if bubbletimer > 0:
		bubbletimer -= delta
	if bubbletimer2 > 0:
		bubbletimer2 -= delta
	
	get_direction()
		
	if Input.is_action_just_pressed("dash"):
		if dashcount == 0: # change to a dynamic variable when adding double dashes
			is_dashing = true
			dashcount += 1
			timer = 0.15
			freezeframetimer = 0.05
		
	if is_dashing == true: # || dashcount == 0: idk if this condition will work test later
		freezeframetimer -= delta
	
	if get_parent().get_script().resource_path.get_file() == "dashlessstage.gd":
		freezeframetimer = -2
	
	if freezeframetimer > 0 || (velocity.length() > 500 && (dashcount == 1 || bubbletimer > 0)) || velocity.length() > 800:
		var frame = Polygon2D.new()
		frame.polygon = polygonchild.polygon
		frame.scale.x = scale.x
		frame.global_position = global_position
		frame.color = polygonchild.color
		frame.modulate.a = 0.7
		get_parent().add_child(frame)
		frametween = frame.create_tween()
		frametween.tween_property(frame, "modulate:a", 0.0, 0.3)
		frametween.tween_callback(frame.queue_free)
		print(frame.global_position)
		
	
	if is_on_floor():
		if groundtimer > 0:
			groundtimer -= delta
		else:
			groundtimer = 0.05
			dashcount = 0
	
	if bubbletimer > 0: # MAKE SO THAT AFTER LEAVING BUBBLE DASH GETS RESTORED, BUT ONLY AFTER LEAVING BUBBLE
		bubbletimer -= delta
	else:
		pass
	
	if is_dashing == true:
		timer -= delta
		velocity.x = (dashspeed * dashdirection.x * 1.5) # the 1.5 just makes the physics work nicer
		velocity.y = (dashspeed * dashdirection.y * 1.4) # same with the 1.4, the physics just works nicer
	if bubblestate == true:
		inbubbletimer -= delta
		velocity = Vector2(0, 0)
		visible = false
	
	#recolouring based on dash
	if dashcount == 1:
		polygonchild.color = Color("04D9FF")
	else:
		polygonchild.color = Color.CRIMSON
	
	move_and_slide()

func get_direction():
	if is_dashing == true:
		return
	dashdirection.y = 0 # resets incase no up/down input
	dashdirection.x = 0 # same here but this should be fixed comment below
	if Input.is_action_pressed("updashcheck"):
		dashdirection.y = -1
	if Input.is_action_pressed("ui_down"):
		dashdirection.y = 1
	# for up/down
	
	if Input.is_action_pressed("ui_left"):
		dashdirection.x = -1
	if Input.is_action_pressed("ui_right"):
		dashdirection.x = 1
	# for left/right
	# this automatically assumes to not dash if player isnt actively pressing left
	# fix this later to dash the direction the player is facing

func _on_dashcrystal_collected():
	dashcount = 0

func _on_bubble_entered(bubbleposition: Vector2):
	global_position = bubbleposition
	bubblestate = true
	inbubbletimer = 5
	print("Bubble entered")

func _on_bubbledash():
	get_direction()
	velocity.x = (dashspeed * dashdirection.x * 1.5) # the 1.5 just makes the physics work nicer
	velocity.y = (dashspeed * dashdirection.y * 1.4) # same with the 1.4, the physics just works nicer
	print("dashreset")
	visible = true
	bubblestate = false
	bubbletimer = 0.05
	bubbletimer2 = 0.06
	dashcount = 0
	if bubbletimer <= 0.1:
		velocity *= 0.75
