extends CharacterBody2D

const SPEED: float = 400.0
signal player1_scored()
signal player2_scored()

signal player1_missed()
signal player2_missed()

func _ready() -> void:
	reset()

func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	move_and_slide()

func reset() -> void:
	position = Vector2(0,0)
	global_position = Vector2(0,0)
	var direction: Vector2 = Vector2.from_angle(randf_range(0, TAU))
	velocity = direction * SPEED

func _on_bounce_area_entered(body: Node2D) -> void:
	print(velocity)
	#velocity = Vector2((velocity.x + randf_range(-180.0, 180.0)) * -1, (velocity.y + randf_range(-180.0, 180.0)) * -1)
	velocity.y = -velocity.y
	print(velocity)
	
	
func _on_player1_entered(body: Node2D) -> void:
	#velocity = -velocity
	var random_angle = deg_to_rad(randf_range(-45.0, 45.0))
	velocity = Vector2.from_angle(random_angle) * SPEED
	player1_scored.emit()
func _on_player2_entered(body: Node2D) -> void:
	#velocity = -velocity
	var random_angle = deg_to_rad(randf_range(-45.0, 45.0))
	var direction = Vector2.from_angle(random_angle)
	direction.x = -direction.x
	velocity = direction * SPEED
	player2_scored.emit()

func _on_death_zone_1_entered(body: Node2D) -> void:
	%Timer.start()
	player1_missed.emit()
func _on_death_zone_2_entered(body: Node2D) -> void:
	%Timer.start()
	player2_missed.emit()
func _on_timer_timeout() -> void:
	%Timer.stop()
	reset()
