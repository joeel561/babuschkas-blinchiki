extends Node2D

var score: int = 0
@onready var score_label: Label = $HUD/Panel/ScoreLabel

func _ready() -> void:
	_setup_level()
	
func _process(_delta: float) -> void:
	pass
	
func _setup_level() -> void:
	var blinchiki = $LevelRoot.get_node_or_null("Blinchiki")
	
	if blinchiki:
		for blinchik in blinchiki.get_children():
			blinchik.collected.connect(_increase_score)

	
	var enemies = $LevelRoot.get_node_or_null("Enemys")
	
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)
	
func _on_player_died(body):
	body.die()


func _increase_score() -> void:
	score += 1
	score_label.text = "SCORE: %s" % score
