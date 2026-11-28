extends Sprite2D


const SPEED = 300.0
const OFFSCREEN_MARGIN = 30.0  

func _physics_process(delta: float) -> void:
	position.x -= SPEED * delta

	# Left edge of the visible area in world coordinates (accounts for camera zoom/position)
	var screen_left := (get_viewport().get_canvas_transform().affine_inverse() * Vector2.ZERO).x
	if global_position.x < screen_left - OFFSCREEN_MARGIN:
		queue_free()
