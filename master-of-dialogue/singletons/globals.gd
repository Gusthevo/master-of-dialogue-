extends Node

var coins := 0
var books := 0
var score := 0
var player_life := 3
var player = null

var current_checkpoint: Area2D = null

func set_checkpoint(checkpoint: Area2D):
	current_checkpoint = checkpoint

func respawn_player():
	if current_checkpoint != null and player != null:
		player.global_position = current_checkpoint.global_position
