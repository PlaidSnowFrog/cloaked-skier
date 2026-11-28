extends Area2D

const SPEED = 300.0
const OFFSCREEN_MARGIN = 16.0

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	position.x += SPEED * delta

	# Right edge of the visible area in world coordinates (assumes the camera is centered on x = 0)
	var screen_right := -(get_viewport().get_canvas_transform().affine_inverse() * Vector2.ZERO).x
	if global_position.x > screen_right + OFFSCREEN_MARGIN:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	# Only the player is a CharacterBody2D; ignore walls and other bodies
	if not body is CharacterBody2D:
		return
	if body.is_parrying():
		return
	
	ScoreManager.remove_score(3)
