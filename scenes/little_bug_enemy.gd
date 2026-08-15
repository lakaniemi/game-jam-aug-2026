extends Enemy

func _physics_process(delta: float) -> void:
  if not GameManager.player:
    return
  
  polygon.rotate(0.1)
  
  var target_pos := GameManager.player.global_position
  velocity = global_position.direction_to(target_pos) * move_speed
  look_at(target_pos)
  move_and_slide()
  super._physics_process(delta)

func on_hit_player() -> void:
  queue_free()
