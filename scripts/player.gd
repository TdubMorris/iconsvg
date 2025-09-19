class_name Player
extends CharacterBody2D

@export var jump_vel : float = 300
@export var speed : float = 10000
@export var gravity : float = 980
@export var friction_coef : float = 0.95


func _physics_process(delta: float) -> void:
	velocity.y += delta * gravity
	
	
	if Input.is_action_pressed("left"):
		velocity.x = -delta * speed
	if Input.is_action_pressed("right"):
		velocity.x = delta * speed
	
	velocity.x *= friction_coef
	
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = -jump_vel
	move_and_slide()
