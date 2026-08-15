extends Enemy

func _physics_process(delta: float) -> void:
  if not GameManager.player:
    return
  
  var target_pos := GameManager.player.global_position
  velocity = global_position.direction_to(target_pos) * move_speed
  look_at(target_pos)
  move_and_slide()
  super._physics_process(delta)

func die() -> void:
  var explosion = explosion_scene.instantiate() as CPUParticles2D
  explosion.global_position = global_position
  explosion.color = original_color
  GameManager.particle_container.add_child(explosion)
  super.die()
