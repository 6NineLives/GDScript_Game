extends CharacterBody2D

class_name GolemEnemy

const SPEED = 30
const ATTACK_RANGE = 40.0
const ATTACK_COOLDOWN = 2.0
const TELEGRAPH_TIME = 0.8

var dir: Vector2 = Vector2.RIGHT
var gravity = 900
var is_golem_chase: bool
var player: CharacterBody2D
@onready var ray_cast_left = $RayCastLeft
@onready var ray_cast_right = $RayCastRight
@onready var animated_sprite = $AnimatedSprite2D

var health = 150
var health_max = 150
var health_min = 0
var dead = false
var taking_damage = false
var is_roaming: bool
var damage_to_deal = 25

# Posture system
var posture = 0.0
var posture_max = 100.0
var posture_broken = false
var last_posture_damage_time = 0.0

# Attack system
var is_attacking = false
var is_telegraphing = false
var can_attack = true
var attack_timer = 0.0

func _ready():
	is_golem_chase = true
	ray_cast_left.enabled = true
	ray_cast_right.enabled = true

func _physics_process(delta):
	Global.golemDamageAmount = damage_to_deal
	Global.golemDamageZone = $GolemDealDamageArea
	
	if not is_on_floor():
		velocity.y += gravity * delta
	
	# Update posture recovery
	update_posture(delta)
	
	# Update attack cooldown
	if !can_attack:
		attack_timer += delta
		if attack_timer >= ATTACK_COOLDOWN:
			can_attack = true
			attack_timer = 0.0
	
	if Global.playerAlive:
		is_golem_chase = true
	elif !Global.playerAlive:
		is_golem_chase = false
	
	# Check for collisions and switch direction if needed.
	if ray_cast_right.is_colliding():
		dir = Vector2.LEFT
		velocity.x = 0
	elif ray_cast_left.is_colliding():
		dir = Vector2.RIGHT
		velocity.x = 0
	
	# Call the move function to handle movement.
	if !is_attacking and !is_telegraphing and !posture_broken:
		move(delta)
	elif posture_broken:
		velocity.x = move_toward(velocity.x, 0, SPEED * 5)
	
	# Check for attack opportunity
	if !dead and !is_attacking and !is_telegraphing and can_attack and !posture_broken:
		check_attack_range()
	
	# Apply the movement.
	move_and_slide()
	
	# Handle animations.
	handle_animation()

func update_posture(delta):
	var time_since_hit = Time.get_ticks_msec() / 1000.0 - last_posture_damage_time
	
	if posture_broken:
		if time_since_hit > 4.0:
			posture_broken = false
			posture = 0
			print("Golem recovered from posture break")
	elif time_since_hit > Global.POSTURE_RECOVERY_DELAY and posture > 0:
		posture = max(0, posture - 20.0 * delta)

func check_attack_range():
	player = Global.playerBody
	if player and is_golem_chase:
		var distance = global_position.distance_to(player.global_position)
		if distance < ATTACK_RANGE:
			start_attack()

func start_attack():
	is_telegraphing = true
	can_attack = false
	velocity.x = 0
	
	# Telegraph animation (wind-up)
	animated_sprite.modulate = Color(1.5, 0.5, 0.5)  # Red tint
	
	await get_tree().create_timer(TELEGRAPH_TIME).timeout
	
	if !dead and !posture_broken:
		is_telegraphing = false
		is_attacking = true
		animated_sprite.modulate = Color.WHITE
		perform_attack()

func perform_attack():
	animated_sprite.play("attack")
	
	# Enable damage hitbox briefly
	var damage_collision = $GolemDealDamageArea/CollisionShape2D
	damage_collision.disabled = false
	
	await get_tree().create_timer(0.5).timeout
	
	damage_collision.disabled = true
	is_attacking = false

func move(_delta):
	player = Global.playerBody
	if !dead and !posture_broken:
		is_roaming = true
		if is_golem_chase and Global.playerAlive and !is_attacking and !is_telegraphing:
			if player:
				var distance = global_position.distance_to(player.global_position)
				# Stop moving when in attack range
				if distance > ATTACK_RANGE:
					velocity.x = position.direction_to(player.position).x * SPEED
					dir.x = abs(velocity.x) / velocity.x if velocity.x != 0 else dir.x
				else:
					velocity.x = 0
			dir.y = 1
		elif taking_damage:
			var knockback_dir = position.direction_to(player.position) * -150
			velocity.x = knockback_dir.x
		else:
			velocity.x = dir.x * SPEED
	else:
		velocity.y += 10 * _delta
		velocity.x = 0

func _on_timer_timeout():
	$Timer.wait_time = choose([8, 5, 10])
	if not is_golem_chase:
		dir = choose([Vector2.RIGHT, Vector2.LEFT])
	print(dir)

func handle_animation():
	if dead:
		if is_roaming:
			is_roaming = false
			animated_sprite.play("death")
			set_collision_layer_value(1, true)
			set_collision_mask_value(1, true)
	elif posture_broken:
		animated_sprite.play("hurt")
		animated_sprite.modulate = Color(0.7, 0.7, 1.0)  # Blue tint for stun
	elif taking_damage:
		animated_sprite.play("hurt")
		await get_tree().create_timer(0.4).timeout
		taking_damage = false
	elif is_attacking:
		# Attack animation handled in perform_attack
		pass
	elif is_telegraphing:
		animated_sprite.play("walk")
	else:
		animated_sprite.play("walk")
		animated_sprite.modulate = Color.WHITE
		if dir.x == -1:
			animated_sprite.flip_h = true
		elif dir.x == 1:
			animated_sprite.flip_h = false	

func choose(array):
	array.shuffle()
	return array.front()

func _on_golem_hitbox_area_entered(area):
	if area == Global.playerDamageZone:
		var damage = Global.playerDamageAmount
		var posture_damage = 30.0
		take_damage(damage)
		take_posture_damage(posture_damage, false)
		
func take_damage(damage):
	health -= damage
	taking_damage = true
	
	# Hitstop
	Global.apply_hitstop(0.05)
	Global.trigger_camera_shake(3.0, 0.15)
	
	if health <= 0:
		health = 0
		dead = true
		handle_death()
	print(str(self), " health: ", health, " posture: ", posture)

func take_posture_damage(amount: float, is_perfect_parry: bool = false):
	if dead:
		return
		
	posture += amount
	last_posture_damage_time = Time.get_ticks_msec() / 1000.0
	
	if is_perfect_parry:
		print("Enemy staggered by perfect parry!")
	
	if posture >= posture_max and !posture_broken:
		posture_broken = true
		is_attacking = false
		is_telegraphing = false
		can_attack = false
		velocity.x = 0
		print("ENEMY POSTURE BROKEN!")
		
		# Vulnerable state
		await get_tree().create_timer(4.0).timeout
		if !dead:
			posture_broken = false
			posture = 0
			can_attack = true

func handle_death() -> void:
	# Handle death logic separately
	if is_on_floor():
		await get_tree().create_timer(1.0).timeout
		self.queue_free()
