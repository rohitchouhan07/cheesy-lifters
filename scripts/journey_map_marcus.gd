extends Control

@onready var back_button: Button = $Margin/VBox/HeaderRow/BackButton
const WorkoutDialog = preload("res://scenes/workout_panel.tscn")
var _dialog: PopupPanel

func _ready() -> void:
	back_button.pressed.connect(_on_back_pressed)
	_dialog = WorkoutDialog.instantiate()
	add_child(_dialog)
	_dialog.workout_started.connect(_on_workout_started)
	
	var stations = get_tree().get_nodes_in_group("stations")
	print("Found stations: ", stations.size())
	for station in stations:
		print("Station: ", station.name, " | Script: ", station.get_script())
		print("Has signal: ", station.has_signal("station_clicked"))
			
	for station in get_tree().get_nodes_in_group("stations"):
		station.station_clicked.connect(_on_station_clicked)
	
func _on_station_clicked(_workout_id: int) -> void:
	print(_workout_id)
	if _workout_id < GameState.WORKOUTS.size():
		_dialog.show_workout(GameState.WORKOUTS[_workout_id])
	else:
		push_warning("No workout found for id: " + str(_workout_id))

func _on_back_pressed() -> void:
	back_button.disabled = true
	get_tree().change_scene_to_file("res://scenes/character_card.tscn")
	
func _on_workout_started(workout_id: int) -> void:
	print("Starting workout: ", workout_id)
