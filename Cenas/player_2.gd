extends Area2D

signal pontua1
@export var speed: float = 100.0
var screen_size: Vector2
var start_position: Vector2 = Vector2(330, 690)

func _ready(): 
	screen_size = get_viewport_rect().size
	position = start_position

func _process(delta):
	var velocity = Vector2.ZERO
	
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if velocity != Vector2.ZERO:
		velocity = velocity.normalized() * speed

	position += velocity * delta
	position.y = clamp(position.y, 0.0, screen_size.y)

	if velocity.y > 0:
		$Animation.play("baixo")
	elif velocity.y < 0:
		$Animation.play("cima")
	elif velocity.x > 0:
		$Animation.play("direita")
	elif velocity.x < 0:
		$Animation.play("esquerda")
	else:
		$Animation.stop()

func _on_body_entered(body):
	if body.name == "LinhaDeChegada":
		emit_signal("pontua1")
		position = start_position
	else:
		$Audio.play()
		position = start_position 
