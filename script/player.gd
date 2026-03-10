extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -550.0
var alive = true

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $JumpSound
@onready var death_sound: AudioStreamPlayer2D = $DeathSound

func _physics_process(delta: float) -> void:
	
	if !alive:
		return
	
	if velocity.x > 1 or velocity.x < -1: 
		animated_sprite_2d.animation = "run"
	elif not is_on_floor():
		animated_sprite_2d.animation = "jump" 
	else: 
		animated_sprite_2d.animation = "idle"
		
	if not is_on_floor():
		velocity += get_gravity() * delta
			
		
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()
		
	var direction := Input.get_axis("left", "right")
		
	if direction: 
		velocity.x = direction * SPEED
	else: 
		velocity.x = move_toward(velocity.x, 0, SPEED)
			
	move_and_slide()
	
	if direction == 1.0: 
		animated_sprite_2d.flip_h = false
	elif direction == -1.0: 
		animated_sprite_2d.flip_h = true


func die() -> void:
	death_sound.play()
	animated_sprite_2d.animation = "death"
	alive = false
	
func bounce() -> void:
	velocity.y = JUMP_VELOCITY * 0.5
