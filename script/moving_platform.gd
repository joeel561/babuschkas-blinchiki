extends AnimatableBody2D

@export var speed := 80.0
@export var distance := 100.0

var start_position: Vector2
var direction := 1.0

func _ready():
	start_position = position


func _physics_process(delta):
	position.x += direction * speed * delta
	
	if position.x > start_position.x + distance:
		direction = -1.0 
	elif position.x < start_position.x - distance:
		direction = 1.0
