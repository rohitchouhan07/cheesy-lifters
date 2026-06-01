extends Control

@onready var ring: Panel = %Ring
@onready var title_label: Label = %TitleLabel
@onready var index_label: Label = %IndexLabel


func setup(data: Dictionary, index: int, progress_index: int) -> void:
	title_label.text = data["title"]
	index_label.text = str(index + 1)
	var cleared: bool = index <= progress_index
	var current: bool = index == progress_index
	if cleared:
		ring.modulate = Color(0.45, 0.85, 0.55) if not current else Color(0.95, 0.75, 0.35)
	else:
		ring.modulate = Color(0.35, 0.35, 0.4)
	modulate.a = 1.0 if cleared else 0.55
