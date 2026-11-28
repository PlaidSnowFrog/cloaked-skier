extends Control

@onready var score_label: Label = $ScoreLabel
@onready var high_label: Label = $HighScore

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_update_score(ScoreManager.score)
	ScoreManager.score_changed.connect(_update_score)
	ScoreManager.new_high_score.connect(_update_high)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _update_score(new_score: int) -> void:
	score_label.text = ("Score: " + str(new_score))

func _update_high(new_score: int) -> void:
	high_label.text = ("High: " + str(new_score))
