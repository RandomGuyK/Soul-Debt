extends CharacterBody2D

@export var speed: int = 300
@export var max_hp: int = 100
@export var drain_rate: float = 0.00003  # 1 HP per second


var hp: int
@onready var anim = $AnimatedSprite2D
@onready var health_bar = get_node("../CanvasLayer/TextureProgressBar")  # correct path


func _ready():
	hp = max_hp

	# Setup health bar
	if health_bar:
		health_bar.max_value = max_hp
		health_bar.value = hp
	else:
		print("⚠️ Health bar not found — check path if renamed.")


func _physics_process(delta):
	var direction = Vector2(
		Input.get_axis("leftmove", "rightmove"),
		Input.get_axis("upmove", "downmove")
	).normalized()

	velocity = direction * speed
	move_and_slide()

	# 🎞️ Animation logic
	if velocity.length() > 0:
		anim.play("walk")
	else:
		anim.play("idle")

	if velocity.x != 0:
		anim.flip_h = velocity.x < 0

	# ❤️ Continuous HP drain while moving
	if velocity.length() > 0:
		hp -= drain_rate * delta
		hp = max(hp, 0)

		if health_bar:
			health_bar.value = hp

		if hp <= 0:
			game_over()


func game_over():
	print("💀 Game Over!")
	get_tree().change_scene_to_file('res://2D Pixel Dungeon Asset Pack v2.0/2D Pixel Dungeon Asset Pack/items and trap_animation/Adventurer/Flat GUI game asset FREE versoin/end.tscn')
