extends CharacterBody2D

const SPEED = 50.0
const DISTANCE = 500  # Quantos pixels ele deve andar antes de voltar
const GRAVITY = 980.0
var direction := 1
var walked_distance := 0.0

@onready var texture := $texture as Sprite2D  # Aqui ajusta pra Sprite2D
@onready var anim:=$anim as AnimationPlayer

@export var enemy_score :=100
func _physics_process(delta: float) -> void:
	# Aplica gravidade
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# Move horizontal
	velocity.x = direction * SPEED
	move_and_slide()

	# Conta quantos pixels já andou
	walked_distance += SPEED * delta

	# Quando andar a distância máxima, inverte a direção
	if walked_distance >= DISTANCE:
		direction *= -1
		walked_distance = 0.0  # Reseta a contagem
	
	# Atualiza o flip dependendo da direção
	texture.flip_h = direction < 0


func _on_anim_animation_finished(anim_name: StringName) -> void:
	if anim_name == "hurt":
		Globals.score += enemy_score
		queue_free()
