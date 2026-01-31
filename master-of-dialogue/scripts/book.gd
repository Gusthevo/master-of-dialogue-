extends Area2D

var books := 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	print("O Player colidiu com o livro")
	$anim.play("collect")
	#Evita a colisão dupla de moedas
	await $collision.call_deferred("queue_free")
	Globals.books += books
	print(Globals.books)
	


func _on_animated_sprite_2d_animation_finished() -> void:
	queue_free()
