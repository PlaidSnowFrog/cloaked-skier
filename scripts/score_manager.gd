# score_manager.gd
extends Node

signal score_changed(new_score: int)
signal new_high_score(high: int)

var score: int = 0
var high: int = 0

func add_score(amount: int) -> void:
	score += amount
	if score > high:
		high = score
		new_high_score.emit(high)
	score_changed.emit(score)

func remove_score(amount: int) -> void:
	if score - amount >= 0:
		score -= amount
		score_changed.emit(score)

func reset() -> void:
	score = 0
	score_changed.emit(score)
