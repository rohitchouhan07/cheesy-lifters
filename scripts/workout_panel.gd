extends Window

signal workout_started(workout_id: int)

@onready var title_label: Label = $VBoxContainer/TitleLabel
@onready var exercise_list: VBoxContainer = $VBoxContainer/ScrollContainer/ExerciseList
@onready var start_button: Button = $VBoxContainer/StartButton

var _workout_id: int = 0

func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	hide()

func show_workout(workout: Dictionary) -> void:
	_workout_id = workout["id"]
	title_label.text = workout["title"]

	# clear old exercises
	for child in exercise_list.get_children():
		child.queue_free()

	# build each exercise row
	for ex in workout["exercises"]:
		var panel = PanelContainer.new()
		var vbox = VBoxContainer.new()

		var name_label = Label.new()
		name_label.text = ex["name"]
		name_label.add_theme_font_size_override("font_size", 20)

		var stats_label = Label.new()
		stats_label.text = "%d sets  |  %s reps  |  Rest: %s" % [
			ex["sets"], ex["reps"], ex["rest"]
		]

		var desc_label = Label.new()
		desc_label.text = ex["description"]
		desc_label.add_theme_color_override("font_color", Color(0.7, 0.7, 0.7))
		desc_label.autowrap_mode = TextServer.AUTOWRAP_WORD

		vbox.add_child(name_label)
		vbox.add_child(stats_label)
		vbox.add_child(desc_label)
		panel.add_child(vbox)
		exercise_list.add_child(panel)
		
	popup_centered()
	
func _on_start_pressed() -> void:
	workout_started.emit(_workout_id)
	hide()
