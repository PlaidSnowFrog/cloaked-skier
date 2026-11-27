extends CharacterBody2D


const SPEED = 300.0
const DESPAWN_X = 600 


func _physics_process(delta: float) -> void:

	velocity.x = SPEED

	if global_position.x > DESPAWN_X:
		queue_free()
	
	move_and_slide()
