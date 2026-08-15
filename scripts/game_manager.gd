extends Node

signal total_score_updated(score: int)
signal game_ended(final_score: int)
var player: CharacterBody2D = null
var total_score = 0
var particle_container: Node2D = null;

func on_enemy_died(score) -> void:
  total_score += score
  total_score_updated.emit(total_score)

func on_player_died() -> void:
  get_tree().paused = true
  game_ended.emit(total_score)

func on_restart() -> void:
  get_tree().paused = false
  total_score = 0
  get_tree().reload_current_scene()
