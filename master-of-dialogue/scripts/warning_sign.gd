extends Node2D

@onready var texture = $texture
@onready var area_sign = $area_sign

const lines : Array[String] = [
	"Opa, então você é o Vicente?",
	"Somos os Professores Italo e Simone", 
	"Esperamos que esteja preparado",
	"Os Prof. Jemerson e Juan falaram que você responderia ao nosso chamado",
	"Derrote todos esses inimigos pela UFC!",
	"Feito isso, conseguirá seu diploma.",
	"Boa sorte, Vicentão!"
]

var player_in_area = false

func _ready():
	# LOG IMPORTANTE: só pra ver se tá tudo certo no início
	print("Warning Signal ready!")

func _process(delta):
	if area_sign.get_overlapping_bodies().size() > 0:
		if not player_in_area:
			texture.show()
			player_in_area = true
			if not DialogManager.is_message_active:
				print("Jogador entrou na área")  # Log para depuração
				DialogManager.start_message(global_position, lines)
	else:
		texture.hide()
		player_in_area = false
		if DialogManager.is_message_active:
			DialogManager.force_close()

func _unhandled_input(event):
	if DialogManager.is_message_active and event.is_action_pressed("interact"):
		if DialogManager.can_advance_message:
			print("Tecla Tab pressionada para avançar o diálogo")  # Log para depuração
			DialogManager.current_line += 1
			if DialogManager.current_line < DialogManager.message_lines.size():
				DialogManager.show_text()
			else:
				DialogManager.close_dialog()
