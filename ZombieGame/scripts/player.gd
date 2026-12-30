extends CharacterBody3D

signal health_changed(current: float, maximum: float)
signal died

@export var max_health: float = 100.0

var health: float
var camera: Camera3D

func _ready() -> void:
	health = max_health
	camera = $Camera3D
	add_to_group("player")
	health_changed.emit(health, max_health)

func take_damage(amount: float) -> void:
	health = maxf(health - amount, 0.0)
	health_changed.emit(health, max_health)
	if health <= 0.0:
		died.emit()

func heal(amount: float) -> void:
	health = minf(health + amount, max_health)
	health_changed.emit(health, max_health)