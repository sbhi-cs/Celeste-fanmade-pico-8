extends Area2D

@onready var collectibleshape = $collectiblepolygon
@onready var collectiblehitbox = $collectiblehitbox

var idle = true
var following = false
var collecting = false
var character
var destroytween

var characterpos = []
var framesfull = false
var collectingtweenstate = false

func _ready() -> void:
	collectibleshape.color = Color8(255, 130, 67)
	
	characterpos.resize(8)

func _physics_process(delta: float) -> void:
	if following == true:
		if framesfull == true && characterpos[0]:
			global_position = characterpos[0]
			
			if character.is_on_floor() && global_position == characterpos[characterpos.size()-1]:
				idle = false
				following = false
				collecting = true
				print("collecting")
	
	if collecting == true && collectingtweenstate == false:
		destroytween = create_tween()
		destroytween.tween_property(self, "modulate:a", 0.0, 0.3)
		destroytween.tween_callback(self.queue_free)
		collectingtweenstate = true
		Global.collected += 1
	
	for i in range(characterpos.size()):
		if character == null:
			break
		if framesfull == true:
			characterpos.pop_front()
			characterpos.push_back(character.global_position)
			break
		if characterpos[i] == null:
			characterpos[i] = character.global_position
			break
		framesfull = true


func _on_body_entered(body: CharacterBody2D) -> void:
	idle = false
	following = true
	collecting = false
	character = body
