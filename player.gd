extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -500.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if is_on_floor():
		velocity.y = -750

	for thing in $"../Area2D".get_overlapping_bodies():
		if thing == self:
			get_tree().reload_current_scene()


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	if global_position.y <= -500:
		$"../CanvasLayer".visible = true
		get_tree().paused = true
