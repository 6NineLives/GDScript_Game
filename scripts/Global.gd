extends Node

var playerBody: CharacterBody2D

var playerAlive: bool
var playerDamageZone: Area2D
var playerDamageAmount: int

var golemDamageZone: Area2D
var golemDamageAmount: int

# Combat system constants
const PERFECT_PARRY_WINDOW = 0.15  # Sekiro-style tight window
const PARRY_WINDOW = 0.3  # Total parry window
const DODGE_IFRAMES = 0.4  # Invincibility frames duration
const HIT_PAUSE_DURATION = 0.08  # Freeze frame on hit
const POSTURE_RECOVERY_DELAY = 2.0  # Time before posture starts recovering

# Camera shake
var camera_shake_amount = 0.0
var camera_shake_duration = 0.0

func apply_hitstop(duration: float = HIT_PAUSE_DURATION):
	Engine.time_scale = 0.1
	await get_tree().create_timer(duration * 0.1).timeout
	Engine.time_scale = 1.0

func trigger_camera_shake(amount: float, duration: float):
	camera_shake_amount = amount
	camera_shake_duration = duration
