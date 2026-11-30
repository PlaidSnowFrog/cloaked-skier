extends Node2D

@export var speed = 300.0
@export var offscreen_margin = 8.0
@export var interaction_score = 0
@export var loss_score = 0

func _physics_process(delta: float) -> void:
	position.x -= speed * delta

	# Left edge of the visible area in world coordinates (accounts for camera zoom/position)
	var screen_left := (get_viewport().get_canvas_transform().affine_inverse() * Vector2.ZERO).x
	if global_position.x < screen_left - offscreen_margin:
		# Parrying at the moment something slips past saves the point
		var player := get_tree().get_first_node_in_group("player")
		if not (player and player.is_parrying()):
			ScoreManager.remove_score(loss_score)
		queue_free()



func _on_body_entered(body: Node2D) -> void:
	if not body is CharacterBody2D:
		return
	if interaction_score < 0:
		# Hazards (passersby) keep going after a hit; a parry blocks the coin loss
		if not body.is_parrying():
			ScoreManager.add_score(interaction_score)
		return

	ScoreManager.add_score(interaction_score * ComboManager.multiplier())
	queue_free()
