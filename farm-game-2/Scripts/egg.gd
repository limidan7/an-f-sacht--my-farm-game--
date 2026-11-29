extends Node2D
var chicken = preload("res://Scenes/chicken.tscn")
@onready var Player = $"../Player"
@onready var chickensnode = %Chickens
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("spawned")
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
	



	


func _on_timer_timeout() -> void:
	print("hatched")
	queue_free()
