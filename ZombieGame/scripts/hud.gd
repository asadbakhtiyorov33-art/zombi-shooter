extends CanvasLayer

@onready var score_label: Label = $ScoreLabel
@onready var health_bar: ProgressBar = $HealthBar
@onready var game_over_panel: Control = $GameOverPanel

var score_value: int = 0

func _ready() -> void:
	game_over_panel.hide()

func set_score(value: int) -> void:
	score_value = value
	score_label.text = "Score: %d" % value

func set_health(current: float, maximum: float) -> void:
	health_bar.max_value = maximum
	health_bar.value = current

func show_game_over(final_score: int) -> void:
	score_label.text = "Game Over! Final score: %d" % final_score
	game_over_panel.show()