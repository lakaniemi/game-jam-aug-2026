class_name Player
extends CharacterBody2D

@onready var bullet_source := $BulletSource
const BULLET_SCENE := preload("res://scenes/simple_bullet.tscn")
signal bullet_fired(bullet_instance: Area2D, location: Vector2, rotation: float)

signal health_changed(current_health: int, max_health: int)

const SPEED = 300.0

# Currently hardcoded
const max_health := 100
const invincibility_time := 0.5
var current_health := 100
var can_take_damage := true

func _ready() -> void:
  GameManager.player = self

func _exit_tree() -> void:
  # Clean up reference if player is destroyed/despawned
  if GameManager.player == self:
    GameManager.player = null

func _physics_process(_delta: float) -> void:
  var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
  velocity = direction * SPEED
  move_and_slide()

  var mouse_pos := get_global_mouse_position()

  # Only rotate if the mouse is far enough away to calculate a direction
  if global_position.distance_to(mouse_pos) > 1.0:
    look_at(mouse_pos)
    
  if Input.is_action_just_pressed("shoot"):
    shoot()

func take_damage(amount: int) -> void:
  if not can_take_damage:
    return
  
  current_health = max(0, current_health - amount)
  health_changed.emit(current_health, max_health)
  
  if current_health <= 0:
    GameManager.on_player_died()
    queue_free()

  can_take_damage = false
  await get_tree().create_timer(invincibility_time).timeout
  can_take_damage = true

func shoot() -> void:
  var bullet = BULLET_SCENE.instantiate()
  bullet.setup_as_player_bullet()
  bullet_fired.emit(bullet, bullet_source.global_position, global_rotation)
