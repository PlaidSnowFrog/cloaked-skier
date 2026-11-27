# score_manager.gd
extends Node

signal score_changed(new_score: int)

var score: int = 0

func add_score(amount: int) -> void:
	score += amount
	score_changed.emit(score)

func remove_score(amount: int) -> void:
	if score-amount >= 0:
		score -= amount
		score_changed.emit(score)

func reset() -> void:
	score = 0
