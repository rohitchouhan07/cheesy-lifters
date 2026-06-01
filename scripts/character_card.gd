extends Control

@onready var continue_button: Button = $ContinueButton  # adjust name to match yours

var _cards: Array = []

func _ready() -> void:
	var characters = GameState.CHARACTERS
	_cards = get_tree().get_nodes_in_group("character_cards")

	for i in _cards.size():
		_cards[i].populate(characters[i])
		_cards[i].card_selected.connect(_on_card_selected)

	continue_button.disabled = true  # disabled until a card is picked
	continue_button.pressed.connect(_on_continue_pressed)

func _on_card_selected(id: String) -> void:
	GameState.set_character(id)
	print("Character " + id + " selected")
	continue_button.disabled = false
	$SelectPlayer.play()
	
	for card in _cards:
		card.set_selected(card._id == id)

func _on_continue_pressed() -> void:
	$BeginJourney.play()
	await $BeginJourney.finished
	
	if GameState.selected_character_id == "marcus":
		get_tree().change_scene_to_file.call_deferred("res://scenes/journey_map_marcus.tscn")
