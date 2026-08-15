class_name Player
extends CharacterBody2D

signal bullet_fired(bullet: Area2D, position: Vector2, rotation: float)
signal health_changed(current_health: int, max_health: int)
signal weapon_swapped(weapon_name: String, heat: float, is_overheated: bool)
signal weapon_heat_changed(heat: float, is_overheated: bool)

@onready var polygon_2d: Polygon2D = $Polygon2D
@onready var bullet_source: Marker2D = $BulletSource
@onready var weapon_holder: Node2D = $WeaponHolder
@onready var audio_player: AudioStreamPlayer2D = $BulletSource/AudioStreamPlayer2D

@export var hurt_sounds: Array[AudioStream] = []

var weapons: Array[WeaponBase] = []
var current_weapon_index: int = 0
var active_weapon: WeaponBase

const SPEED = 400.0

# Currently hardcoded
const max_health := 100
const invincibility_time := 0.5
var current_health := 100
var can_take_damage := true

func _ready() -> void:
  GameManager.player = self
  
  for child in weapon_holder.get_children():
    if child is WeaponBase:
      weapons.append(child)
      child.bullet_fired.connect(func(b, p, r): bullet_fired.emit(b, p, r))
      child.heat_changed.connect(func(heat, overheated): _on_weapon_heat_changed(child, heat, overheated))

  if weapons.size() > 0:
    equip_weapon(0)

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
    
# Input-based weapon switching
  if Input.is_action_just_pressed("next_weapon"):
    switch_weapon(1)
  elif Input.is_action_just_pressed("previous_weapon"):
    switch_weapon(-1)

  # Firing logic
  if Input.is_action_pressed("shoot") and active_weapon:
    if active_weapon.can_fire():
      active_weapon.fire(bullet_source)
      play_weapon_sound()

func take_damage(amount: int) -> void:
  if not can_take_damage:
    return
  
  current_health = max(0, current_health - amount)
  health_changed.emit(current_health, max_health)
  
  if current_health <= 0:
    GameManager.on_player_died()
    queue_free()

  if not hurt_sounds.is_empty():
    var random_sound = hurt_sounds.pick_random()
    GameManager.play_sound_at_pos(random_sound, global_position)

  can_take_damage = false
  await get_tree().create_timer(invincibility_time).timeout
  can_take_damage = true

func switch_weapon(step: int) -> void:
  if weapons.size() <= 1: return
  var next_idx = posmod(current_weapon_index + step, weapons.size())
  equip_weapon(next_idx)

func equip_weapon(index: int) -> void:
  current_weapon_index = index
  active_weapon = weapons[current_weapon_index]
  polygon_2d.color = active_weapon.player_color
  weapon_swapped.emit(active_weapon.weapon_name, active_weapon.heat, active_weapon.is_overheated)

func _on_weapon_heat_changed(source_weapon: WeaponBase, heat: float, is_overheated: bool) -> void:
  # FILTER: Only forward heat updates if it belongs to the ACTIVE weapon!
  if source_weapon == active_weapon:
    weapon_heat_changed.emit(heat, is_overheated)

func play_weapon_sound() -> void:
  if active_weapon and active_weapon.shoot_sound:
    audio_player.stream = active_weapon.shoot_sound
    audio_player.play()
