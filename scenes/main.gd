extends Node2D

@onready var player := $Player
@onready var projectile_container := $ProjectileContainer
@onready var particle_container := $ParticleContainer
@onready var hud := $HUD

func _ready() -> void:
  player.bullet_fired.connect(projectile_container.spawn_bullet)

  player.health_changed.connect(hud.update_health)
  hud.update_health(player.current_health, player.max_health)
  
  player.weapon_swapped.connect(hud.on_weapon_swapped)
  player.weapon_heat_changed.connect(hud.on_heat_changed)
  if player.active_weapon:
    hud.on_weapon_swapped(player.active_weapon.weapon_name, player.active_weapon.heat, player.active_weapon.is_overheated)

  GameManager.total_score_updated.connect(hud.update_score)
  hud.update_score(GameManager.total_score)

  GameManager.game_ended.connect(hud.show_game_over_screen)

  GameManager.particle_container = particle_container
