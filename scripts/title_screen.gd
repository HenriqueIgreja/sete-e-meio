extends Node2D

@onready var jogar = $Jogar
@onready var regras = $regras

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Jogar Button
func _on_jogar_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

# Regras Button
func _on_regras_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/rules.tscn")
