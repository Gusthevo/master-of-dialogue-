extends Node

@onready var dialog_box_scene = preload("res://prefabs/dialog_box.tscn")

var message_lines : Array[String] = []
var current_line = 0

var dialog_box : Control = null
var dialog_box_position := Vector2.ZERO

var is_message_active := false
var can_advance_message := false

func start_message(position : Vector2, lines : Array[String]):
	if is_message_active:
		return  # Se já está mostrando uma mensagem, não faz nada.
		
	message_lines = lines.duplicate()  # Garante que a array original não seja modificada
	dialog_box_position = position
	current_line = 0  # Começa sempre da primeira linha ao iniciar
	show_text()
	is_message_active = true

func show_text():
	if dialog_box != null:
		dialog_box.queue_free()  # Mata qualquer caixa anterior pendente (fail-safe)

	dialog_box = dialog_box_scene.instantiate()
	dialog_box.text_display_finished.connect(_on_all_text_displayed)
	get_tree().root.add_child(dialog_box)

	# Centraliza no ponto desejado (se necessário ajustar para centrar melhor, só falar)
	dialog_box.global_position = dialog_box_position - (dialog_box.size / 2)

	dialog_box.display_text(message_lines[current_line])
	can_advance_message = false  # Previne pular antes da hora

func _on_all_text_displayed():
	can_advance_message = true  # Agora pode avançar

func _unhandled_input(event):
	if is_message_active and can_advance_message and event.is_action_pressed("ui_accept"):
		current_line += 1
		if current_line < message_lines.size():
			show_text()
		else:
			close_dialog()

func close_dialog():
	if dialog_box != null:
		dialog_box.queue_free()
		dialog_box = null

	is_message_active = false
	can_advance_message = false
	current_line = 0
