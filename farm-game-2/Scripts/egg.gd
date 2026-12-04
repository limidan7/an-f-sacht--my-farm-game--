extends Node2D
var Level = "res://Scenes/Level.tscn"
var chicken = load("res://Scenes/chicken.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
	



	



func _on_timer_timeout() -> void:
	print("hatched")

	var chickeninstance = chicken.instantiate()
	print(chickeninstance)
	chickeninstance.global_position = global_position

	get_parent().add_child(chickeninstance)
	queue_free()
