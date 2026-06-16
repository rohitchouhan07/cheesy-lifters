extends Node2D

signal station_clicked(workout_id: int)

@export var workout_id: int = 0

func _ready() -> void:
	$Area2D.input_pickable = true
	$Area2D.input_event.connect(_on_input_event)

func _on_input_event(_viewport, event, _shape_idx) -> void:
	if event is InputEventScreenTouch and event.pressed:
		station_clicked.emit(workout_id)
	elif event is InputEventMouseButton and event.pressed:
		station_clicked.emit(workout_id)
