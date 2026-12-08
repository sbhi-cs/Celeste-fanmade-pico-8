extends Area2D

@onready var hitbox = $CollisionShape2D
@onready var timerlabel = $"../timerlabel"
@onready var sprite = get_parent()
var inbubble = false
var bubbledirection = Vector2(0, 0)
var bubbleposition = Vector2(0, 0)
var timer = 0
var intimer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timerlabel.global_position = Vector2((global_position.x-27), (global_position.y-8))
	bubbleposition = global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if timer <= 0:
		sprite.visible = true
		hitbox.set_deferred("disabled", false)
	else:
		timer -= delta
	
	if inbubble == true:
		if Input.is_action_pressed("updashcheck"):
			bubbledirection.y = -5
		elif Input.is_action_pressed("ui_down"):
			bubbledirection.y = 5
		else:
			bubbledirection.y = 0
		# for up/down
	
		if Input.is_action_pressed("ui_left"):
			bubbledirection.x = -5
		elif Input.is_action_pressed("ui_right"):
			bubbledirection.x = 5
		else:
			bubbledirection.x = 0
		# for left/right
		
		if intimer >= 0:
			intimer -= delta
			timerlabel.text = " " + str(intimer).pad_decimals(2)
			timerlabel.visible = true
		
		if intimer <= 0:
			timerlabel.text = " 0.00"
			timerlabel.visible = false
		
		if Input.is_action_just_pressed("dash") || intimer <= 0:
			bubbledirection = Vector2(0, 0)
			inbubble = false
			Eventbus.bubbledash.emit()
			sprite.visible = false
			hitbox.set_deferred("disabled", true)
			timerlabel.visible = false
			intimer = -0.1
			timer = 2
		sprite.global_position = Vector2(bubbleposition.x + bubbledirection.x, bubbleposition.y + bubbledirection.y)
	


func _on_body_entered(body: Node2D) -> void:
	Eventbus.resetdash.emit()
	Eventbus.enterbubble.emit(global_position)
	intimer = 5
	inbubble = true
	print("in bubble")
	timerlabel.visible = true
