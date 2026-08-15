extends Node2D

@onready var player := $Player
@onready var projectile_container := $ProjectileContainer
@onready var hud := $HUD

func _ready() -> void:
  player.bullet_fired.connect(projectile_container.spawn_bullet)

  player.health_changed.connect(hud.update_health)
  hud.update_health(player.current_health, player.max_health)

  GameManager.total_score_updated.connect(hud.update_score)
  hud.update_score(GameManager.total_score)

  GameManager.game_ended.connect(hud.show_game_over_screen)
