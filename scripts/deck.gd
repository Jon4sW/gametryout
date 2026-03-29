extends Node2D


@export var card_scene : PackedScene = load("res://scenes/Things/Cards/card.tscn")

var deck : Array = []


func _ready():
	create_deck()


func create_deck():
	
	deck = [
		{"name":"knowlage_card","cost":1},
		{"name":"sword_card","cost":1},
		{"name":"sword_card","cost":1},
		{"name":"sword_card","cost":1},
		{"name":"summon_card","cost":1}
	]

	deck.shuffle()


func draw_card():

	if deck.is_empty():
		return null

	var data = deck.pop_back()

	var card = card_scene.instantiate()
	card.setup(data.name, data.cost)

	return card



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
