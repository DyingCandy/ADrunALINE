
extends Node2D

@onready var enemy_scene : PackedScene = preload("res://Scenes/Entiites/enemy.tscn")
@onready var player: CharacterBody2D = $"../Player"
@export var explotionScene : PackedScene
@export var explotionIndicatorScene : PackedScene

@export var min_spawn_radius : float = 200
@export var max_spawn_radius : float = 500


func spawn_enemy():
	var angle = randf_range(0, TAU)
	var radius = randf_range(min_spawn_radius, max_spawn_radius)
	var offset = player.global_position + Vector2.RIGHT.rotated(angle) * radius
	while offset.x > 930 or offset.x < -930 or offset.y < -640 or offset.y > 640:
		angle = randf_range(0, TAU)
		radius = randf_range(min_spawn_radius, max_spawn_radius)
		offset = player.global_position + Vector2.RIGHT.rotated(angle) * radius
	
	var enemy = enemy_scene.instantiate()
	enemy.global_position = offset
	enemy.target = player
	add_child(enemy)

func spawn_explotion():
	var indicator = explotionIndicatorScene.instantiate()
	indicator.global_position = (player.global_position + player.velocity * 0.5).clamp(Vector2(-930, -640), Vector2(930, 640))
	indicator.player = player
	add_child(indicator)

func spawn_explotion_at(pos : Vector2):
	var explotionInstnace = explotionScene.instantiate()
	explotionInstnace.global_position = pos
	explotionInstnace.player = player
	add_child(explotionInstnace)

func spawn_explotion_directly():
	var explotionInstnace = explotionScene.instantiate()
	explotionInstnace.global_position = (player.global_position + player.velocity * 0.5).clamp(Vector2(-930, -640), Vector2(930, 640))
	explotionInstnace.player = player
	add_child(explotionInstnace)

func _on_spawn_timer_timeout() -> void:
	spawn_enemy()

func _on_explotion_spawner_timeout() -> void:
	spawn_explotion()
