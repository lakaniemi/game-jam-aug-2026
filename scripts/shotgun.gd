extends WeaponBase

@export var pellet_count: int = 5
@export var spread_degrees: float = 20.0

func fire(bullet_source: Marker2D) -> void:
  if not can_fire(): return
  register_shot()
  
  for i in range(pellet_count):
    var spread = deg_to_rad(randf_range(-spread_degrees / 2.0, spread_degrees / 2.0))
    var bullet = bullet_scene.instantiate()
    bullet.setup_as_player_bullet()
    bullet.speed = randf_range(bullet_speed * 0.85, bullet_speed * 1.15)
    bullet.damage = bullet_damage
    
    bullet_fired.emit(bullet, bullet_source.global_position, bullet_source.global_rotation + spread)
