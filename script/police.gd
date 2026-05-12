extends Node2D

const SPEED = 30.0
var direction = -1.0
var dead := false

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

signal player_died

func _ready() -> void:
	animated_sprite_2d.flip_h = true

func _process(delta: float) -> void:
	position.x += direction * SPEED * delta


func _on_timer_timeout() -> void:
	direction *= -1
	animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h

func _on_hurt_box_body_entered(body: Node2D) -> void:
	if dead:
		return
		
	if body.name == "Player" and body.alive: 
		emit_signal("player_died", body)


func _on_stomp_box_body_entered(body: Node2D) -> void:
	if dead: 
		return
	if body.name == "Player" and body.alive:
		body.bounce()
		_die()


func _die() -> void: 
	dead = true
	animated_sprite_2d.play("die")
	direction = 0
	await animated_sprite_2d.animation_finished
	queue_free()
	
