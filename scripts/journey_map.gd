extends Control

@onready var title_label: Label = %MapTitle
@onready var subtitle: Label = %Subtitle
@onready var path_container: Control = %PathContainer
@onready var back_button: Button = %BackButton
@onready var demo_advance: Button = %DemoAdvanceButton

const MAP_NODE_SCENE := preload("res://scenes/map_node.tscn")


func _ready() -> void:
	back_button.pressed.connect(_on_back_pressed)
	demo_advance.pressed.connect(_on_demo_advance)
	_build_map()
	_refresh_header()


func _refresh_header() -> void:
	var ch := GameState.get_character()
	if ch.is_empty():
		title_label.text = "Your journey"
		subtitle.text = ""
	else:
		title_label.text = "%s's journey" % ch["display_name"]
		subline_for_character(ch)


func subline_for_character(ch: Dictionary) -> void:
	subtitle.text = ch.get("tagline", "")


func _build_map() -> void:
	for c in path_container.get_children():
		c.queue_free()
	var nodes := GameState.JOURNEY_NODES.duplicate()
	nodes.sort_custom(func(a, b): return a["order"] < b["order"])
	var n := nodes.size()
	if n == 0:
		return
	var size := path_container.size
	if size.x < 10 or size.y < 10:
		await get_tree().process_frame
		size = path_container.size
	var margin := 48.0
	var usable_w := maxf(size.x - margin * 2, 100.0)
	var usable_h := maxf(size.y - margin * 2, 100.0)
	for i in n:
		var data: Dictionary = nodes[i]
		var t := float(i) / float(maxi(n - 1, 1))
		var wave := sin(t * PI) * 0.35
		var px := margin + t * usable_w
		var py := margin + usable_h * (0.35 + wave)
		var mn: Control = MAP_NODE_SCENE.instantiate()
		path_container.add_child(mn)
		mn.position = Vector2(px, py) - mn.size * 0.5
		if mn.has_method("setup"):
			mn.setup(data, i, GameState.journey_progress_index)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/character_select.tscn")


func _on_demo_advance() -> void:
	GameState.advance_journey()
	_build_map()
