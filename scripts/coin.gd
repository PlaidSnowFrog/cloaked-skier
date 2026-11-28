extends Area2D

const SPEED = 300.0
const OFFSCREEN_MARGIN = 8.0  # roughly the coin's width, so it's fully gone

func _physics_process(delta: float) -> void:
	position.x -= SPEED * delta

	# Left edge of the visible area in world coordinates (accounts for camera zoom/position)
	var screen_left := (get_viewport().get_canvas_transform().affine_inverse() * Vector2.ZERO).x
	if global_position.x < screen_left - OFFSCREEN_MARGIN:
		ScoreManager.remove_score(1)
		queue_free()



func _on_body_entered(body: Node2D) -> void:
	ScoreManager.add_score(1)
	queue_free()
