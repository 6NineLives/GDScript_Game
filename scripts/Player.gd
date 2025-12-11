extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D
@onready var deal_damage_zone = $DealDamageZone
@onready var player_hitbox = $PlayerHitbox
@onready var camera = $Camera2D

const SPEED = 300.0
const JUMP_VELOCITY = -300.0
const DODGE_SPEED = 450.0
const STAMINA_MAX = 100.0
const STAMINA_REGEN = 25.0  # Per second
const ATTACK_STAMINA_COST = 20.0
const DODGE_STAMINA_COST = 25.0

var attack_type: String
var current_attack: bool
var is_dodging: bool = false
var is_blocking: bool = false
var is_parrying: bool = false
var parry_window_active: bool = false
var perfect_parry_window_active: bool = false
var invincible: bool = false

var gravity = 900

# Health and Defense
var health = 100
var health_max = 100
var health_min = 0
var can_take_damage: bool
var dead: bool

# Stamina System
var stamina = STAMINA_MAX
var stamina_regenerating = true

# Posture System (Sekiro-style)
var posture = 0.0
var posture_max = 100.0
var posture_broken = false
var last_posture_damage_time = 0.0

# Dodge roll
var dodge_direction = Vector2.ZERO

func _ready():
	Global.playerBody = self
	current_attack = false
	dead = false
	can_take_damage = true
	Global.playerAlive = true
	is_dodging = false
	is_blocking = false
	invincible = false

func _physics_process(delta):
	Global.playerDamageZone = deal_damage_zone
	
	# Update stamina
	update_stamina(delta)
	
	# Update posture recovery
	update_posture(delta)
	
	# Camera shake
	update_camera_shake(delta)
	
	if not is_on_floor():
		velocity.y += gravity * delta

	if !dead and !posture_broken:
		# Dodge roll with i-frames
		if Input.is_action_just_pressed("jump") and !is_dodging and !current_attack and stamina >= DODGE_STAMINA_COST:
			if !is_on_floor():
				# Air dodge
				start_dodge()
			elif is_on_floor():
				# Ground roll
				velocity.y = JUMP_VELOCITY
		
		# Block/Parry system
		handle_blocking()
		
		var direction = Input.get_axis("move_left", "move_right")
		
		if is_dodging:
			# Dodge movement
			velocity.x = dodge_direction.x * DODGE_SPEED
		elif !current_attack and !is_blocking:
			# Normal movement
			if direction:
				velocity.x = direction * SPEED
			else:
				velocity.x = move_toward(velocity.x, 0, SPEED)
		elif is_blocking:
			# Slow movement while blocking
			velocity.x = move_toward(velocity.x, 0, SPEED * 2)
		
		# Attack system
		if not current_attack and !is_dodging and !is_blocking:
			if Input.is_action_just_pressed("left_mouse") or Input.is_action_just_pressed("right_mouse"):
				if stamina >= ATTACK_STAMINA_COST:
					current_attack = true
					consume_stamina(ATTACK_STAMINA_COST)
					if Input.is_action_just_pressed("left_mouse") and is_on_floor():
						attack_type = "regular"
					elif Input.is_action_just_pressed("right_mouse") and is_on_floor():
						attack_type = "sky"
					else:
						attack_type = "fall"
					set_damage(attack_type)
					handle_attack_animation(attack_type)
		
		if !is_dodging and !current_attack:
			handle_movement_animation(direction)
		
		check_hitbox()
	elif posture_broken:
		# Stunned state
		velocity.x = move_toward(velocity.x, 0, SPEED * 3)
		animated_sprite.play("block")  # Use block as stun animation
		
	move_and_slide()

func handle_blocking():
	# Right mouse hold for block, tap for parry
	if Input.is_action_just_pressed("right_mouse") and is_on_floor() and !current_attack:
		start_parry()
	elif Input.is_action_pressed("right_mouse") and is_on_floor() and !current_attack and !is_parrying:
		is_blocking = true
		animated_sprite.play("block")
	elif Input.is_action_just_released("right_mouse"):
		is_blocking = false
		is_parrying = false
		parry_window_active = false
		perfect_parry_window_active = false

func start_parry():
	is_parrying = true
	is_blocking = true
	parry_window_active = true
	perfect_parry_window_active = true
	animated_sprite.play("block")
	
	# Perfect parry window (tight)
	await get_tree().create_timer(Global.PERFECT_PARRY_WINDOW).timeout
	perfect_parry_window_active = false
	
	# Extended parry window
	await get_tree().create_timer(Global.PARRY_WINDOW - Global.PERFECT_PARRY_WINDOW).timeout
	parry_window_active = false
	
func start_dodge():
	is_dodging = true
	invincible = true
	consume_stamina(DODGE_STAMINA_COST)
	
	# Get dodge direction
	var input_dir = Input.get_axis("move_left", "move_right")
	if input_dir != 0:
		dodge_direction = Vector2(input_dir, 0)
	else:
		dodge_direction = Vector2(1 if !animated_sprite.flip_h else -1, 0)
	
	animated_sprite.play("roll")
	
	# I-frames duration
	await get_tree().create_timer(Global.DODGE_IFRAMES).timeout
	invincible = false
	is_dodging = false

func update_stamina(delta):
	if stamina_regenerating and stamina < STAMINA_MAX:
		stamina = min(stamina + STAMINA_REGEN * delta, STAMINA_MAX)

func consume_stamina(amount: float):
	stamina = max(0, stamina - amount)
	stamina_regenerating = false
	await get_tree().create_timer(1.0).timeout
	stamina_regenerating = true

func update_posture(delta):
	var time_since_hit = Time.get_ticks_msec() / 1000.0 - last_posture_damage_time
	
	if posture_broken:
		# Check if stun is over
		if time_since_hit > 3.0:
			posture_broken = false
			posture = 0
	elif time_since_hit > Global.POSTURE_RECOVERY_DELAY and posture > 0:
		# Recover posture
		posture = max(0, posture - 30.0 * delta)

func update_camera_shake(delta):
	if Global.camera_shake_duration > 0:
		Global.camera_shake_duration -= delta
		camera.offset = Vector2(
			randf_range(-Global.camera_shake_amount, Global.camera_shake_amount),
			randf_range(-Global.camera_shake_amount, Global.camera_shake_amount)
		)
	else:
		camera.offset = Vector2.ZERO
	
func check_hitbox():
	if invincible:
		return
		
	var hitbox_areas = player_hitbox.get_overlapping_areas()
	var damage: int = 0
	var posture_damage: float = 0.0
	
	if hitbox_areas:
		var hitbox = hitbox_areas.front()
		if hitbox.get_parent() is GolemEnemy:
			var enemy = hitbox.get_parent() as GolemEnemy
			damage = Global.golemDamageAmount
			posture_damage = 25.0
			
			# Check for parry
			if perfect_parry_window_active:
				# Perfect parry!
				perform_perfect_parry(enemy)
				return
			elif parry_window_active:
				# Normal parry
				perform_parry(enemy)
				return
			elif is_blocking:
				# Blocked attack
				perform_block(damage, posture_damage)
				return
			
	if can_take_damage and damage > 0:
		take_damage(damage, posture_damage)

func perform_perfect_parry(enemy: GolemEnemy):
	print("PERFECT PARRY!")
	# Stagger enemy heavily
	enemy.take_posture_damage(80.0, true)
	
	# Visual feedback
	Global.apply_hitstop(0.15)
	Global.trigger_camera_shake(8.0, 0.3)
	
	# Restore some stamina and health
	stamina = min(stamina + 30, STAMINA_MAX)
	health = min(health + 10, health_max)
	posture = max(0, posture - 30)
	
	can_take_damage = false
	await get_tree().create_timer(0.5).timeout
	can_take_damage = true

func perform_parry(enemy: GolemEnemy):
	print("Parry!")
	# Stagger enemy
	enemy.take_posture_damage(40.0, false)
	
	# Visual feedback
	Global.apply_hitstop(0.08)
	Global.trigger_camera_shake(4.0, 0.2)
	
	# Restore some stamina
	stamina = min(stamina + 15, STAMINA_MAX)
	posture = max(0, posture - 15)
	
	can_take_damage = false
	await get_tree().create_timer(0.3).timeout
	can_take_damage = true

func perform_block(damage: int, posture_damage: float):
	# Take reduced damage and posture damage
	var reduced_damage = damage * 0.3
	health -= reduced_damage
	posture += posture_damage * 0.5
	last_posture_damage_time = Time.get_ticks_msec() / 1000.0
	
	print("Blocked! Health: ", health, " Posture: ", posture)
	
	# Check posture break
	if posture >= posture_max:
		posture_broken = true
		print("POSTURE BROKEN!")
		Global.trigger_camera_shake(6.0, 0.4)
	
	# Knockback
	var knockback_dir = -1 if animated_sprite.flip_h else 1
	velocity.x = knockback_dir * 200
	
	Global.trigger_camera_shake(2.0, 0.15)
	
	can_take_damage = false
	await get_tree().create_timer(0.5).timeout
	can_take_damage = true
		
func take_damage(damage: int, posture_damage: float = 20.0):
	if damage != 0:
		if health > 0:
			health -= damage
			posture += posture_damage
			last_posture_damage_time = Time.get_ticks_msec() / 1000.0
			
			print("player health: ", health, " posture: ", posture)
			
			# Hitstop and camera shake
			Global.apply_hitstop()
			Global.trigger_camera_shake(5.0, 0.2)
			
			# Check posture break
			if posture >= posture_max and !posture_broken:
				posture_broken = true
				print("POSTURE BROKEN!")
				Global.trigger_camera_shake(8.0, 0.5)
			
			if health <= 0:
				health = 0
				dead = true
				Global.playerAlive = false
				handle_death_animation()
			else:
				# Knockback
				var enemy_pos = Global.golemDamageZone.global_position if Global.golemDamageZone else global_position
				var knockback_dir = sign(global_position.x - enemy_pos.x)
				velocity.x = knockback_dir * 300
				
			take_damage_cooldown(1.0)
		
func handle_death_animation():
	animated_sprite.play("die")
	await get_tree().create_timer(3.5).timeout
	



func take_damage_cooldown(wait_time):
	can_take_damage = false
	await get_tree().create_timer(wait_time).timeout
	can_take_damage = true

func handle_movement_animation(direction):
	if is_blocking:
		return  # Keep block animation
		
	if is_on_floor() and not current_attack and not is_dodging:
		if abs(velocity.x) < 10:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
			toggle_flip_sprite(direction)
	elif not is_on_floor() and not current_attack and not is_dodging: 
		animated_sprite.play("jump")
		
func toggle_flip_sprite(dir):
	if dir == 1: 
		animated_sprite.flip_h = false
		deal_damage_zone.scale.x = 1
	elif dir == -1:
		animated_sprite.flip_h = true
		deal_damage_zone.scale.x = -1
	
func handle_attack_animation(attack):
	if current_attack:
		var animation = str(attack, "_attack")
		print(animation)
		animated_sprite.play(animation)
		toggle_damage_collisions(attack)
		
func toggle_damage_collisions(attack):
	var damage_zone_collision = deal_damage_zone.get_node("CollisionShape2D")
	var wait_time: float
	if attack == "sky":
		wait_time = 1
	elif attack == "regular":
		wait_time = 1
	elif attack == "fall":
		wait_time = 1
	damage_zone_collision.disabled = false
	await get_tree().create_timer(wait_time).timeout
	damage_zone_collision.disabled = true

func _on_animated_sprite_2d_animation_finished():
	current_attack = false
	if animated_sprite.animation == "roll":
		is_dodging = false

func set_damage(attack):
	var current_damage_to_deal: int
	if attack == "regular":
		current_damage_to_deal = 12
	elif attack == "sky":
		current_damage_to_deal = 20
	elif attack == "fall":
		current_damage_to_deal = 25
	Global.playerDamageAmount = current_damage_to_deal
