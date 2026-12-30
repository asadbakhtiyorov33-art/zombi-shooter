extends Node3D

const SPAWN_INTERVAL := 2.5
const ZOMBIE_SCENE_PATH := "res://scenes/zombie.tscn"
const ZOMBIE_MAX := 40
const ZOMBIE_SPAWN_RADIUS := 14.0

@onready var player: CharacterBody3D = $Player
@onready var spawn_area: Node3D = $SpawnArea

var zombie_scene: PackedScene
var spawn_timer: float = 0.0
var zombies_alive: int = 0
var score: int = 0
var game_over: bool = false

func _ready() -> void:
	zombie_scene = load(ZOMBIE_SCENE_PATH)
	player.health_changed.connect(_on_health_changed)
	player.died.connect(_on_game_over)
	get_tree().call_group("hud", "set_score", 0)

func _process(delta: float) -> void:
	if game_over:
		return
	spawn_timer += delta
	if spawn_timer >= SPAWN_INTERVAL and zombies_alive < ZOMBIE_MAX:
		spawn_timer = 0.0
		_spawn_zombie()

func _spawn_zombie() -> void:
	if zombie_scene == null:
		return
	var z: Node3D = zombie_scene.instantiate()
	spawn_area.add_child(z)
	z.zombie_died.connect(_on_zombie_died)
	z.position = _spawn_position()
	zombies_alive += 1

func _spawn_position() -> Vector3:
	var ang := randf() * TAU
	return Vector3(cos(ang) * ZOMBIE_SPAWN_RADIUS, 0.0, sin(ang) * ZOMBIE_SPAWN_RADIUS)

func _on_zombie_died(points: int) -> void:
	zombies_alive -= 1
	score += points
	get_tree().call_group("hud", "set_score", score)

func _on_health_changed(current: float, maximum: float) -> void:
	get_tree().call_group("hud", "set_health", current, maximum)

func _on_game_over() -> void:
	game_over = true
	get_tree().call_group("hud", "show_game_over", score)