class_name WeaponBase
extends Node2D

signal bullet_fired(bullet: Node2D, position: Vector2, rotation: float)
signal heat_changed(current_heat: float, is_overheated: bool)

@export var weapon_name: String = "Weapon"
@export var player_color: Color = Color.WHITE
@export var shoot_sound: AudioStream

# Bullet Configuration
@export var bullet_scene: PackedScene = preload("res://scenes/simple_bullet.tscn")
@export var fire_rate: float = 0.2
@export var bullet_speed: float = 700.0
@export var bullet_damage: int = 10

# Heat / Overheat Configuration
@export var heat_per_shot: float = 15.0
@export var cooldown_rate: float = 25.0

var heat: float = 0.0
var is_overheated: bool = false
var fire_cooldown_timer: float = 0.0

func _physics_process(delta: float) -> void:
  if fire_cooldown_timer > 0.0:
    fire_cooldown_timer -= delta

  if heat > 0.0:
    heat = max(0.0, heat - cooldown_rate * delta)
    if is_overheated and heat <= 0.0:
      is_overheated = false
    
    heat_changed.emit(heat, is_overheated)

func can_fire() -> bool:
  return fire_cooldown_timer <= 0.0 and not is_overheated

func register_shot() -> void:
  fire_cooldown_timer = fire_rate
  heat += heat_per_shot
  if heat >= 100.0:
    heat = 100.0
    is_overheated = true
  
  heat_changed.emit(heat, is_overheated)

# Virtual method - overridden by child weapons
func fire(_bullet_source: Marker2D) -> void:
  pass
