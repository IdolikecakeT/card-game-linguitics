extends Resource
class_name card_data

@export var card_name : String
@export var card_description : String
@export var card_type : String
@export var image : Texture2D
@export var card_archetype : String

@export var card_effects : card_ability

func apply_card_effects(cardplayerindex:int,cardinfo:card_data):
	#has nothing for now
	# preferably, the effects will be stored in the card_data resource and applied here, but for now, we will just print the card's name and description
	print("Card played: %s by player %d" % [cardinfo.card_name, cardplayerindex])
	cardinfo.card_effects.activate()

