extends Node2D

const ChaserEnemy = preload("res://scenes/chaser_enemy.tscn")
const LittleBugEnemy = preload("res://scenes/little_bug_enemy.tscn")

@export var enemy_scenes: Array[PackedScene] = [ChaserEnemy, ChaserEnemy, ChaserEnemy, LittleBugEnemy]
@export var min_wait_time: float = 5.0
@export var max_wait_time: float = 10.0

@onready var polygon: Polygon2D = $Polygon2D

var original_color: Color

func _ready() -> void:
  original_color = polygon.color
  run_spawner_loop()

func run_spawner_loop() -> void:
  while is_instance_valid(self):
    var random_delay := randf_range(min_wait_time, max_wait_time)
    await get_tree().create_timer(random_delay).timeout
    await pulse_green_twice()
    spawn_enemy()

func pulse_green_twice() -> void:
  var pulse_color := Color.GREEN

  for i in range(2):
    var tween := create_tween()
    tween.tween_property(polygon, "color", pulse_color, 0.5)
    tween.tween_property(polygon, "color", original_color, 0.5)
    await tween.finished

func spawn_enemy() -> void:
  var enemy_scene = enemy_scenes.pick_random()
  var enemy := enemy_scene.instantiate() as Node2D
  enemy.global_position = global_position
  %EnemyContainer.add_child(enemy)
