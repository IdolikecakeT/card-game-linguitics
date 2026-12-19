extends Node2D
@onready var gameinfo = get_parent()
@onready var playerhand = $'/root/Game/hand'
# button + other mechanics (coming soon) can only be interacted w/ if it is their turn or anarchy state

func _ready() -> void:
	pass
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	# if its their turn
	drawcard(gameinfo.get_current_player()[1],1)


func drawcard(player:int,amount):
	for card in range(amount):
		var source = gameinfo.players[player].deck
		if source.is_empty():
			source = gameinfo.saidpile
		
		if source.is_empty():
			print("no cards remaining!")
			break 
		
		var randomcardindex = randi_range(0, source.size() - 1)
		playerhand.move_card(source,gameinfo.players[player].hand,randomcardindex)



func startout(players : Array):
	for index in range(len(gameinfo.players)):
		drawcard(index,gameinfo.startingcardsamount)
