extends CharacterBody2D

const SPEED = 300.0

func _physics_process(delta: float) -> void:
	var direction: Vector2 = Input.get_vector("null", "null", "up1", "down1")
		
	velocity = direction * SPEED
	move_and_slide()
