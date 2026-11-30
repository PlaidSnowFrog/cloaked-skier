extends CharacterBody2D

const SPEED = 200.0

const PARRY_WINDOW := 0.4
const PARRY_COOLDOWN := 0.8

var parry_time := 0.0
var cooldown := 0.0

func _ready() -> void:
	add_to_group("player")

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("game_up", "game_down")
	if direction:
		velocity.y = direction * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	move_and_slide()

func _process(delta: float) -> void:
	parry_time = max(parry_time - delta, 0.0)
	cooldown = max(cooldown - delta, 0.0)
	
	if Input.is_action_just_pressed("game_parry") and cooldown == 0.0:
		parry_time = PARRY_WINDOW
		cooldown = PARRY_COOLDOWN

func is_parrying() -> bool:
	return parry_time > 0.0
