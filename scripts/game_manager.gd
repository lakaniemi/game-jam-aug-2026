extends Node

const GAME_OVER_SOUND := preload("res://sounds/game_over.wav")

signal total_score_updated(score: int)
signal game_ended(final_score: int)
var player: CharacterBody2D = null
var total_score = 0
var particle_container: Node2D = null;

func on_enemy_died(score) -> void:
  total_score += score
  total_score_updated.emit(total_score)

func on_player_died() -> void:
  play_global_sound(GAME_OVER_SOUND)
  get_tree().paused = true
  game_ended.emit(total_score)

func on_restart() -> void:
  get_tree().paused = false
  total_score = 0
  get_tree().reload_current_scene()

func play_sound_at_pos(stream: AudioStream, pos: Vector2) -> void:
  if not stream: return
  var audio_player := AudioStreamPlayer2D.new()
  audio_player.stream = stream
  audio_player.global_position = pos
  audio_player.autoplay = true
  audio_player.finished.connect(audio_player.queue_free)
  add_child(audio_player)

func play_global_sound(stream: AudioStream) -> void:
  if not stream: return
  var audio_player := AudioStreamPlayer.new()
  audio_player.stream = stream
  audio_player.process_mode = Node.PROCESS_MODE_ALWAYS
  audio_player.autoplay = true
  audio_player.finished.connect(audio_player.queue_free)
  add_child(audio_player)
