extends Node2D
var chicken = preload("res://Scenes/chicken.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("spawned")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func hatch():
	var chickeninstance = chicken.instantiate()
	add_child(chickeninstance)
	chickeninstance.global_position = global_position
	print("hatched chicken")
	self.queue_free()
	
	


func _on_timer_timeout() -> void:
	hatch()
