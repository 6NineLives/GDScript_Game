extends Node2D

@onready var health_bar = $CombatUI/MarginContainer/VBoxContainer/HealthBar
@onready var stamina_bar = $CombatUI/MarginContainer/VBoxContainer/StaminaBar
@onready var posture_bar = $CombatUI/MarginContainer/VBoxContainer/PostureBar
@onready var level_info = $CombatUI/LevelInfo
@onready var enemies_node = $Enemies

var player: CharacterBody2D
var total_enemies = 0
var enemies_defeated = 0
var level_complete = false

func _ready():
	await get_tree().create_timer(0.1).timeout
	player = Global.playerBody
	
	# Count total enemies
	total_enemies = enemies_node.get_child_count()
	update_level_info()
	
	# Animate torches
	animate_torches()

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
	
	# Check for defeated enemies
	check_enemies()

func check_enemies():
	var current_enemies = 0
	for enemy in enemies_node.get_children():
		if enemy.has_method("is_alive"):
			if !enemy.dead:
				current_enemies += 1
	
	enemies_defeated = total_enemies - current_enemies
	update_level_info()
	
	# Check for level completion
	if current_enemies == 0 and !level_complete:
		level_complete = true
		show_victory()

func update_level_info():
	level_info.text = "CASTLE SIEGE\nEnemies: %d / %d" % [enemies_defeated, total_enemies]

func show_victory():
	var victory_label = Label.new()
	victory_label.text = "CASTLE CONQUERED!"
	victory_label.position = Vector2(300, 300)
	victory_label.add_theme_font_size_override("font_size", 48)
	victory_label.modulate = Color(1, 0.8, 0.2)
	add_child(victory_label)
	
	# Animate victory text
	var tween = create_tween()
	tween.tween_property(victory_label, "scale", Vector2(1.5, 1.5), 1.0)
	tween.tween_property(victory_label, "modulate:a", 0.0, 2.0)

func animate_torches():
	# Animate torch flickering
	for torch in $Lighting.get_children():
		if torch is PointLight2D:
			var tween = create_tween()
			tween.set_loops()
			var base_energy = torch.energy
			tween.tween_property(torch, "energy", base_energy * 0.8, randf_range(0.3, 0.6))
			tween.tween_property(torch, "energy", base_energy * 1.2, randf_range(0.3, 0.6))
