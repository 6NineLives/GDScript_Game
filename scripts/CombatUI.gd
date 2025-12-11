extends CanvasLayer

@onready var health_bar = $MarginContainer/VBoxContainer/HealthBar
@onready var stamina_bar = $MarginContainer/VBoxContainer/StaminaBar
@onready var posture_bar = $MarginContainer/VBoxContainer/PostureBar
@onready var parry_indicator = $ParryIndicator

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
		
		# Show parry indicator
		if player.perfect_parry_window_active:
			parry_indicator.visible = true
			parry_indicator.modulate = Color(1, 1, 0)  # Yellow for perfect
		elif player.parry_window_active:
			parry_indicator.visible = true
			parry_indicator.modulate = Color(0.7, 0.7, 1.0)  # Blue for normal
		else:
			parry_indicator.visible = false
