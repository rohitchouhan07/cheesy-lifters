extends Control

@onready var back_button: Button = $Margin/VBox/HeaderRow/BackButton

func _ready() -> void:
	back_button.pressed.connect(_on_back_pressed)


func _on_back_pressed() -> void:
	$BackButton.play()
	get_tree().change_scene_to_file.call_deferred("res://scenes/character_card.tscn")
