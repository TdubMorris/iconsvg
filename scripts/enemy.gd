extends CharacterBody2D

@export var jump_vel : float = 300
@export var speed : float = 5000
@export var gravity : float = 980
@export var friction_coef : float = 0.95
@export var radius : float = 100

func _physics_process(delta: float) -> void:
	velocity.y += delta * gravity
	
	var player = get_tree().get_first_node_in_group("Player") as CharacterBody2D
	
	if player.position.distance_to(position) < radius:
		if player.position.x < position.x:
			velocity.x = -delta * speed
		elif player.position.x > position.x:
			velocity.x = delta * speed
		if player.position.y < position.y and is_on_floor():
			velocity.y = -jump_vel
	
	move_and_slide()
	
	
	




func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		get_tree().change_scene_to_file("res://scenes/death_screen.tscn")
