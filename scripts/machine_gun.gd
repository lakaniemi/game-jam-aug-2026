extends WeaponBase

@export var spray_degrees: float = 7.0

func fire(bullet_source: Marker2D) -> void:
  if not can_fire(): return
  register_shot()
  
  var spray = deg_to_rad(randf_range(-spray_degrees, spray_degrees))
  var bullet = bullet_scene.instantiate()
  bullet.setup_as_player_bullet()
  bullet.speed = bullet_speed
  bullet.damage = bullet_damage
  
  bullet_fired.emit(bullet, bullet_source.global_position, bullet_source.global_rotation + spray)
