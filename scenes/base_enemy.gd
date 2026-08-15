class_name Enemy
extends CharacterBody2D

var explosion_scene: PackedScene = preload("res://scenes/explosion.tscn")

@export var death_sound: AudioStream

@export var max_health: int = 50
@export var move_speed: float = 100.0
@export var collision_damage: float = 10.0
@export var score_on_kill: int = 1

@onready var polygon: Polygon2D = $Polygon2D

var current_health: int
var original_color: Color
var flash_tween: Tween

func _ready() -> void:
  current_health = max_health
  if polygon:
    original_color = polygon.color

func take_damage(amount: int) -> void:
  current_health -= amount
  flash_hit()
  if current_health <= 0:
    die()

func flash_hit() -> void:
  if not polygon:
    return

  if flash_tween and flash_tween.is_running():
    flash_tween.kill()
    
  polygon.color = Color.WHITE
  
  flash_tween = create_tween()
  flash_tween.tween_property(polygon, "color", original_color, 0.15)\
    .set_trans(Tween.TRANS_QUAD)\
    .set_ease(Tween.EASE_OUT)

func die() -> void:
  if death_sound:
    GameManager.play_sound_at_pos(death_sound, global_position)
  GameManager.on_enemy_died(score_on_kill)
  queue_free()

func _physics_process(_delta: float) -> void:
  for i in get_slide_collision_count():
    var collision = get_slide_collision(i)
    var collider = collision.get_collider()
    if collider is Player:
      collider.take_damage(collision_damage)
      on_hit_player()
      
func on_hit_player() -> void:
  pass
