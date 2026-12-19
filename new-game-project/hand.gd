# manages the cards the player has in their hand - also which cards can be played based on the game state
extends Control
@onready var gameinfo = get_parent()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func move_card(takefrom:Array,taketo:Array,index:int):
	if takefrom.is_empty():
		print("error empty")
		return

	var chosencard = takefrom[index]

	# Remove it from the deck
	takefrom.remove_at(index)
	# Add the card to the handn 
	taketo.append(chosencard)
	get_node("/root/Game/hand").update_hand(gameinfo.current_player)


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
		card.card_play_attempt.connect(on_card_play_attempt)


func on_card_play_attempt(data):
	print("cardplayattempt")
	var current_player_index = gameinfo.get_current_player()
	var hand = gameinfo.players[current_player_index].hand
	var cardindex = hand.find(data)
	if cardindex == -1:
		print("Error: Card not found in player's hand.")
		return
	play_card(current_player_index, cardindex)

func play_card(playerindex:int, cardindex:int):
	# moves the card from the players hand to the said pile and then updates the ui
	var card_data = gameinfo.players[playerindex].hand[cardindex]
	move_card(gameinfo.players[playerindex].hand, gameinfo.saidpile, cardindex)
	#insert the actions for what happens next here
	
func _on_child_entered_tree(node: Node) -> void:
	pass # Replace with function body.
