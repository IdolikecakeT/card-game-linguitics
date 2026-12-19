extends Control
var data : card_data

signal card_play_attempt

func _ready() -> void:
	apply_data()

func apply_data() -> void:
	if data == null:
		push_warning("Card UI has no card_data")
		return
	$Name.text = data.card_name
	$Description.text = data.card_description
	$archetype.text = data.card_archetype
	$TextureRect.texture = data.image
	$TextureRect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	$TextureRect.size = Vector2(120, 160)
	$Name.position = Vector2(10, 10)
	$Description.position = Vector2(10, 125)
	$archetype.position = Vector2(10, 145)

func set_data(card: card_data) -> void:
	data = card
	if is_node_ready():
		apply_data()

func check_playeable()-> bool:
	return true
	print('checking if playable')
	#will check if the card can be played based on the game state and return true or false
	#will check player's turn, anarchy state, card type compatibility, other special conditions


func _on_cardbutton_pressed() -> void:
	if check_playeable() == true:
		card_play_attempt.emit(data)
	else:
		print('not playable')
		# other visual thing here later
