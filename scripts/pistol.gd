extends WeaponBase

func fire(bullet_source: Marker2D) -> void:
  if not can_fire(): return
  register_shot()
  
  var bullet = bullet_scene.instantiate()
  bullet.setup_as_player_bullet()
  bullet.global_position = bullet_source.global_position
  bullet.rotation = bullet_source.global_rotation
  bullet.speed = bullet_speed
  bullet.damage = bullet_damage
  get_tree().current_scene.add_child(bullet)
