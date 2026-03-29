extends Node2D


@export var spacing := 140
@export var draw_time := 0.25

var cards : Array = []


func add_card(card):

	add_child(card)

	# Start the card at deck position (offscreen or deck location)
	card.global_position = Vector2(0, -300)

	cards.append(card)

	arrange_cards()


func arrange_cards():

	var count = cards.size()

	if count == 0:
		return

	var start_x = -((count - 1) * spacing) / 2

	for i in range(count):

		var card = cards[i]

		var target_pos = Vector2(
			start_x + i * spacing,
			0
		)

		card.base_position = target_pos

		var tween = create_tween()

		tween.tween_property(
			card,
			"position",
			target_pos,
			draw_time
		).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
