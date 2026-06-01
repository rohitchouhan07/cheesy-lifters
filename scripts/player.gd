extends Node2D

signal card_selected(id: String)

var _id: String = ""

func populate(data: Dictionary) -> void:
	_id = data["id"]
	$ColorRect.color = data["accent"]
	$Name.text = data["display_name"]
	$Tagline.text = data["tagline"]
	$Button.text = data["display_name"]
	$Button.disabled = false
	$Button.pressed.connect(_on_select_pressed)

func _on_select_pressed() -> void:
	card_selected.emit(_id)

func set_selected(selected: bool) -> void:
	$Button.text = "Selected" if selected else $Name.text
