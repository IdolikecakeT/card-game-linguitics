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

func play_card(playerindex:int,cardindex:int,cardinfo:card_data):
	# Check if the card can be played
	if not $handui.get_child(cardindex).check_playeable():
		print("Card cannot be played!")
		return

	# moves the card from the players hand to the said pile and then updates the ui
	move_card(gameinfo.players[playerindex].hand,gameinfo.saidpile,cardindex)



func _on_child_entered_tree(node: Node) -> void:
	pass # Replace with function body.
