# manages the cards the player has in their hand - also which cards can be played based on the game state
extends Control
@onready var gameinfo = get_parent()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func update_hand(player_index:int):
	# Remove the currently displayed cards
	for card in $handui.get_children():
		card.queue_free()

	# Create a visual card for each card in the player's hand
	var card_scene = load("res://card.tscn")
	for card_data_resource in gameinfo.players[player_index].hand:
		var card = card_scene.instantiate()
		card.set_data(card_data_resource)
		$handui.add_child(card)

func play_card(playerindex:int,cardindex:int,cardinfo:card_data):
	# Check if the card can be played
	if not $handui.get_child(cardindex).check_playeable():
		print("Card cannot be played!")
		return

	# Remove the card from the player's hand
	var card_to_play = gameinfo.players[playerindex].hand[cardindex]
	gameinfo.players[playerindex].hand.remove_at(cardindex)

	# Add the card to the said pile
	gameinfo.saidpile.append(card_to_play)
	
	# Apply the card's effects
	apply_card_effects(playerindex,cardinfo)

	# Update the hand UI
	update_hand(playerindex)

func apply_card_effects(cardplayerindex:int,cardinfo:card_data):
	#has nothing for now
	# preferably, the effects will be stored in the card_data resource and applied here, but for now, we will just print the card's name and description
	print("Card played: %s by player %d" % [cardinfo.card_name, cardplayerindex])