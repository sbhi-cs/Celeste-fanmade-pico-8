extends Node2D

@onready var character = $character


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.stage += 1
	var character = get_node("character")
	character.changescreen.connect(_change_screen)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("tomenu"):
		get_tree().change_scene_to_file("res://menu_screen.tscn")
		Global.stage = 1
	
	if character.is_dashing == true:
		character.dashcount = 0
		character.is_dashing = false
		Global.deaths += 1
		character.global_position = Vector2(48 , 400)
		character.velocity = Vector2(0, 0)
		# kills the player on dash
		# thats why its for dashless stages :D
		

func _change_screen():
	get_tree().change_scene_to_file("res://stage_" + str(Global.stage+1) + ".tscn")
	
