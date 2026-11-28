extends Control

@onready var next_key: Label = $Next_Key
@onready var combo_label: Label = $Combo

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Ask ComboManager to call our functions whenever these signals fire
	ComboManager.next_key_changed.connect(_on_next_key_changed)
	ComboManager.combo_changed.connect(_on_combo_changed)
	# The first key was picked before this HUD existed, so show the current values now
	_on_next_key_changed(ComboManager.next_key())
	_on_combo_changed(ComboManager.combo)


func _on_next_key_changed(key: String) -> void:
	next_key.text = key

func _on_combo_changed(combo: int) -> void:
	combo_label.text = str(combo)
