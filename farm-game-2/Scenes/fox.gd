extends CharacterBody2D

func _ready():
	global_position = get_global_mouse_position()
	
	
func _process(delta: float) -> void:
	pass
	
	
	

	


func _on_chicken_detect_area_area_entered(area: Area2D) -> void:
	if area is Chicken:
		print("sees chicken")
		
