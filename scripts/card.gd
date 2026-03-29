extends CharacterBody2D


@onready var _animated_sprite = $AnimatedSprite2D2
@onready var _collision_shape = $CollisionShape2D

var dragging := false


var card_name : String
var cost : int

var hover_height := -40
var normal_scale := Vector2(1,1)
var hover_scale := Vector2(1.15,1.15)

var base_position : Vector2
var hovering := false

func setup(name, energy_cost):
	card_name = name
	cost = energy_cost
	$AnimatedSprite2D2.play(name)


func _ready():
	base_position = position


func _on_mouse_entered():
	hovering = true
	hover_effect()


func _on_mouse_exited():
	hovering = false
	reset_effect()


func hover_effect():

	var tween = create_tween()

	tween.tween_property(
		self,
		"position",
		base_position + Vector2(0, hover_height),
		0.15
	)

	tween.parallel().tween_property(
		self,
		"scale",
		hover_scale,
		0.15
	)


func reset_effect():

	var tween = create_tween()

	tween.tween_property(
		self,
		"position",
		base_position,
		0.15
	)

	tween.parallel().tween_property(
		self,
		"scale",
		normal_scale,
		0.15
	)

func _input_event(viewport, event, shape_idx):
	
	# when clicked on 
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			dragging = event.pressed
			
			
func _process(delta: float) -> void:
	
	# move the card when clicked on
	if dragging:
		global_position = get_global_mouse_position()
		
	

#
#
#func _mouse_enter() -> void:
	#var amimations = ["knowlage_card", "sword_card", "summon_card"]
	#var index = amimations.find(_animated_sprite.get("animation")) +1
	#if index == amimations.size():
		#index = 0
	#print(amimations, amimations.size())
	#_animated_sprite.play(amimations[index])
	#
	#print("hello")
