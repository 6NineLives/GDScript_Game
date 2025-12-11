extends Node2D

@onready var health_bar = $HealthBar
@onready var posture_bar = $PostureBar
var enemy: GolemEnemy

func _ready():
	enemy = get_parent() as GolemEnemy
	if enemy:
		health_bar.max_value = enemy.health_max
		posture_bar.max_value = enemy.posture_max

func _process(_delta):
	if enemy:
		health_bar.value = enemy.health
		posture_bar.value = enemy.posture
		
		# Color code posture bar
		if enemy.posture > 70:
			posture_bar.modulate = Color(1, 0.3, 0.3)
		elif enemy.posture > 40:
			posture_bar.modulate = Color(1, 0.8, 0.3)
		else:
			posture_bar.modulate = Color(0.8, 0.8, 1.0)
		
		# Hide when dead
		if enemy.dead:
			visible = false
