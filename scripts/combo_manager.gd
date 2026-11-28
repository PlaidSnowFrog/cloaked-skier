extends Node

signal next_key_changed(key: String)   
signal combo_changed(combo: int)       

const WINDOW := 2.0
const KEYS := {
	"game_i": "I",
	"game_j": "J",
	"game_k": "K",
	"game_l": "L",
}

var combo := 0
var next_action: String
var time_left := 0.0

func _ready() -> void:
	_pick_next_key()

func _process(delta: float) -> void:
	if combo > 0:
		time_left -= delta
		if time_left <= 0.0:
			break_combo()

func _unhandled_input(event: InputEvent) -> void:
	for action in KEYS:
		if event.is_action_pressed(action):  # ignores held-key repeats
			if action == next_action:
				combo += 1
				time_left = WINDOW
				combo_changed.emit(combo)
			else:
				break_combo()  
			_pick_next_key()
			return

func next_key() -> String:
	return KEYS[next_action]

func multiplier() -> int:
	return 1 + combo / 5  # x2 at 5, x3 at 10, ...

func break_combo() -> void:
	if combo > 0:
		combo = 0
		combo_changed.emit(combo)

func _pick_next_key() -> void:
	next_action = KEYS.keys().pick_random()
	next_key_changed.emit(next_key())
