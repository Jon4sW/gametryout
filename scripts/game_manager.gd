extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



@onready var deck = $Deck
@onready var hand = $HandZone





func _on_button_pressed() -> void:
	var card = deck.draw_card()

	if card != null:
		hand.add_card(card)
