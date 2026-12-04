extends Area2D
@onready var timer = $"../Timer"
@onready var Player = get_tree().get_first_node_in_group("Player")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	monitoring = false
	$"../Sprite2D".z_index = 1
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _on_area_entered(area: Area2D) -> void:
	if area is pickerup:
		print("picked up")
		await pickupanimation()
		get_parent().queue_free()


func _on_timer_timeout() -> void:
	monitoring = true
	
func pickupanimation():
	var tween = create_tween()
	tween.tween_property($"../Sprite2D", "scale", Vector2.ZERO, 0.3)
	await tween.finished
