extends Node2D

@onready var health_bar = $CombatUI/MarginContainer/VBoxContainer/HealthBar
@onready var stamina_bar = $CombatUI/MarginContainer/VBoxContainer/StaminaBar
@onready var posture_bar = $CombatUI/MarginContainer/VBoxContainer/PostureBar

var player: CharacterBody2D

func _ready():
	await get_tree().create_timer(0.1).timeout
	player = Global.playerBody

func _process(_delta):
	if player:
		# Update health bar
		health_bar.value = player.health
		health_bar.max_value = player.health_max
		
		# Update stamina bar
		stamina_bar.value = player.stamina
		stamina_bar.max_value = player.STAMINA_MAX
		
		# Update posture bar
		posture_bar.value = player.posture
		posture_bar.max_value = player.posture_max
		
		# Change posture bar color based on danger
		if player.posture > 70:
			posture_bar.modulate = Color(1, 0.3, 0.3)  # Red
		elif player.posture > 40:
			posture_bar.modulate = Color(1, 0.8, 0.3)  # Orange
		else:
			posture_bar.modulate = Color(0.8, 0.8, 1.0)  # Blue
