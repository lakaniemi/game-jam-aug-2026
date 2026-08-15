extends Node2D

func spawn_bullet(bullet: Area2D, pos: Vector2, rot: float) -> void:
  bullet.global_position = pos
  bullet.global_rotation = rot
  add_child(bullet)
