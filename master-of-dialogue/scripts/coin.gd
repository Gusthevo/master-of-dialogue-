extends Area2D

var coins := 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	print("O Player colidiu com a chave")
	$anim.play("collect")
	#Evita a colisão dupla de moedas
	await $collision.call_deferred("queue_free")
	Globals.coins += coins
	print(Globals.coins)
	


func _on_anim_animation_finished() -> void:
	queue_free()
