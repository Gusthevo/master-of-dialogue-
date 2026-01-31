extends Area2D

var is_active = false
@onready var anim: AnimatedSprite2D = $anim

func _on_body_entered(body: Node2D) -> void:
	if body.name != "Vicente" or is_active:
		return
	activate_checkpoint()

func activate_checkpoint():
	Globals.set_checkpoint(self)
	print("Checkpoint ativado na posição:", global_position)
	anim.play("raising")
	is_active = true

func _on_anim_animation_finished() -> void:
	if anim.animation == "raising":
		anim.play("checked")
