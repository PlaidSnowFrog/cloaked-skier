extends Control

@onready var score_label: Label = $ScoreLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_update_score(ScoreManager.score)
	ScoreManager.score_changed.connect(_update_score)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _update_score(new_score: int) -> void:
	score_label.text = ("Score: " + str(new_score))
