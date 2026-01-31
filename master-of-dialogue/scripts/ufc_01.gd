extends Node2D

@onready var player := $Vicente as CharacterBody2D
@onready var player_scene = preload("res://actors/vicente.tscn")

@onready var camera := $camera as Camera2D
@onready var control: Control = $HUD/control

# Chamado quando o nó entra na árvore de cena pela primeira vez.
func _ready() -> void:
	Globals.player = player
	Globals.player.follow_camera(camera)
	Globals.player.player_has_died.connect(on_player_died)
	control.time_is_up.connect(game_over)
	Globals.player_life = 3

# Chamado a cada frame. 'delta' é o tempo decorrido desde o frame anterior.
func _process(delta: float) -> void:
	pass

func reload_game():
	await get_tree().create_timer(1.0).timeout
	get_tree().reload_current_scene()

func game_over():
	get_tree().change_scene_to_file("res://prefabs/game_over.tscn")

func on_player_died():
	game_over()
