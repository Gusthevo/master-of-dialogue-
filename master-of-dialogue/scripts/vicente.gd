extends CharacterBody2D

const SPEED = 200.0
const JUMP_FORCE = -400.0
var is_jumping := false

var knockback_vector := Vector2.ZERO

@onready var animation := $anim as AnimatedSprite2D
@onready var remote_transform := $remote as RemoteTransform2D

signal player_has_died

func _physics_process(delta: float) -> void:
	# Add gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE
		is_jumping = true
	elif is_on_floor():
		is_jumping = false

	# Get movement direction.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		velocity.x = direction * SPEED
		animation.flip_h = direction < 0

	# Apply knockback if it exists
	if knockback_vector != Vector2.ZERO:
		velocity += knockback_vector

	# Escolhe a animação dependendo do estado
	if is_on_floor():
		if direction != 0:
			animation.play("run")
		else:
			animation.play("idle")
	else:
		# Está no ar = usa animação de pulo, mesmo se estiver andando no ar
		animation.play("jump")

	# Desacelera se nada for pressionado
	if direction == 0:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func _on_hurtbox_body_entered(body: Node2D) -> void:
	if Globals.player_life <= 0:  # Muda para <= para assegurar que 0 vidas também conta como morte
		queue_free()
		emit_signal("player_has_died")  # Emite o sinal quando o jogador morrer
	else:
		var knockback_direction = sign(global_position.x - body.global_position.x)
		take_damage(Vector2(50 * knockback_direction, -29))

func follow_camera(camera):
	var camera_path = camera.get_path()
	remote_transform.remote_path = camera_path

func take_damage(knockback_force := Vector2.ZERO, duration := 0.25):
	if Globals.player_life > 0:
		Globals.player_life -= 1
	else:
		queue_free()
		emit_signal("player_has_died")  # Emite o sinal quando o jogador morrer
	
	if knockback_force != Vector2.ZERO:
		knockback_vector = knockback_force
		
		var knockback_tween := get_tree().create_tween()
		knockback_tween.parallel().tween_property(self, "knockback_vector", Vector2.ZERO, duration)
		animation.modulate = Color(1, 0, 0, 1)
		knockback_tween.parallel().tween_property(animation, "modulate", Color(1,1,1,1), duration)
