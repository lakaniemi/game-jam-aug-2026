extends Area2D

# # Called when the node enters the scene tree for the first time.
# func _ready() -> void:
# 	pass # Replace with function body.

@export var speed: float = 900.0
@export var damage: int = 10

func _ready() -> void:
  body_entered.connect(_on_body_entered)

func setup_as_player_bullet() -> void:
  set_collision_layer_value(Globals.CollisionLayer.PLAYER, true)
  set_collision_mask_value(Globals.CollisionLayer.ENEMY, true)

func setup_as_enemy_bullet() -> void:
  set_collision_layer_value(Globals.CollisionLayer.ENEMY, true)
  set_collision_mask_value(Globals.CollisionLayer.PLAYER, true)

func _physics_process(delta: float) -> void:
  position += speed * delta * transform.x

func _on_body_entered(body: Node2D) -> void:
  if body is Enemy:
    body.take_damage(damage)
  queue_free()
