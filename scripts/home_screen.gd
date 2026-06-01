extends Control

const CARD_SCENE := preload("res://scenes/character_card.tscn")

@onready var grid: GridContainer = %CharacterGrid
@onready var continue_button: Button = %ContinueButton
@onready var welcome_audio: AudioStreamPlayer = $WelcomeAudio

func _ready() -> void:
	welcome_audio.play()
	print("game loaded")
	continue_button.disabled = false
	continue_button.pressed.connect(_on_continue_pressed)
	GameState.character_changed.connect(_on_character_changed)

func _on_character_changed(_id: String) -> void:
	continue_button.disabled = GameState.selected_character_id.is_empty()


func _on_continue_pressed() -> void:
	$BeginJourney.play()
	await $BeginJourney.finished
	print("changing scene")
	get_tree().change_scene_to_file.call_deferred("res://scenes/character_card.tscn")
