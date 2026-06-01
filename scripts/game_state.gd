extends Node
## Holds the player's chosen bodybuilder and journey progress (persist later with save file).

signal character_changed(id: String)

const CHARACTERS: Array[Dictionary] = [
	{
		"id": "marcus",
		"display_name": "Marcus",
		"tagline": "Classic bulk & discipline",
		"accent": Color(0.78, 0.45, 0.35),
	},
	{
		"id": "dana",
		"display_name": "Dana",
		"tagline": "Powerlifting focus",
		"accent": Color(0.35, 0.55, 0.78),
	},
	{
		"id": "kenji",
		"display_name": "Kenji",
		"tagline": "Athletic & agile",
		"accent": Color(0.40, 0.72, 0.52),
	},
	{
		"id": "sofia",
		"display_name": "Sofia",
		"tagline": "Sculpt & conditioning",
		"accent": Color(0.72, 0.42, 0.65),
	},
]

## Map milestones: id, title, order. Extend with rewards, unlock rules, etc.
const JOURNEY_NODES: Array[Dictionary] = [
	{"id": "start", "title": "First gym day", "order": 0},
	{"id": "routine", "title": "Found your split", "order": 1},
	{"id": "plateau", "title": "Broke a plateau", "order": 2},
	{"id": "comp", "title": "First comp / PR week", "order": 3},
	{"id": "legacy", "title": "Coach others", "order": 4},
]

var selected_character_id: String = ""
## Highest milestone index reached (0 = only start cleared). Hook to your gameplay.
var journey_progress_index: int = 0


func set_character(id: String) -> void:
	selected_character_id = id
	character_changed.emit(id)


func get_character() -> Dictionary:
	for c in CHARACTERS:
		if c["id"] == selected_character_id:
			return c
	return {}
	
func get_all_characters() -> Array[Dictionary]:
	return CHARACTERS

func advance_journey() -> void:
	journey_progress_index = mini(journey_progress_index + 1, JOURNEY_NODES.size() - 1)
