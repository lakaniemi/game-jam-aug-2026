extends CanvasLayer

@onready var health_bar: ProgressBar = $Control/HealthBar
@onready var health_text: Label = $Control/HealthText
@onready var score_text: Label = $Control/ScoreText
@onready var game_over_screen: Control = $GameOverScreen
@onready var final_score_text: Label = $GameOverScreen/VBoxContainer/ScoreText
@onready var restart_button: Button = $GameOverScreen/VBoxContainer/RestartButton
@onready var weapon_heat_bar: ProgressBar = $Control/WeaponHeatBar
@onready var weapon_name: Label = $Control/WeaponName

var health_tween: Tween

func _ready() -> void:
  restart_button.pressed.connect(_on_restart_button_press)

func update_score(score: int) -> void:
  score_text.text = "Score: %d" % score

func update_health(current_hp: int, max_hp: int) -> void:
  health_bar.max_value = max_hp
  
  if health_tween and health_tween.is_running():
    health_tween.kill()
    
  health_tween = create_tween()
  health_tween.tween_property(health_bar, "value", current_hp, 0.25)\
    .set_trans(Tween.TRANS_QUAD)\
    .set_ease(Tween.EASE_OUT)
  
  health_text.text = str(current_hp)

func on_weapon_swapped(new_weapon_name: String, heat: float, is_overheated: bool) -> void:
  weapon_name.text = new_weapon_name
  on_heat_changed(heat, is_overheated)

func on_heat_changed(heat: float, is_overheated: bool) -> void:
  weapon_heat_bar.value = heat
  weapon_heat_bar.modulate = Color.RED if is_overheated else Color.WHITE

func show_game_over_screen(final_score: int) -> void:
  final_score_text.text = "Final score: %d" % final_score
  game_over_screen.show()

func _on_restart_button_press() -> void:
  GameManager.on_restart()
