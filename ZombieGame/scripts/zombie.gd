extends CharacterBody3D

signal zombie_died(points: int)

@export var speed: float = 1.8
@export var health: float = 40.0
@export var contact_damage: float = 12.0

var player: Node3D

func _ready() -> void:
	add_to_group("zombies")
	player = get_tree().get_first_node_in_group("player")

func _physics_process(_delta: float) -> void:
	if player == null or not is_instance_valid(player):
		queue_free()
		return
	var dir: Vector3 = player.global_position - global_position
	dir.y = 0.0
	if dir.length() > 0.01:
		velocity = dir.normalized() * speed
		move_and_slide()
	if global_position.distance_to(player.global_position) < 1.8:
		player.take_damage(contact_damage)

func take_hit(amount: float) -> void:
	health -= amount
	if health <= 0.0:
		zombie_died.emit(10)
		queue_free()