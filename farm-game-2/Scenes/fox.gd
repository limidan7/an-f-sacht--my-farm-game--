extends CharacterBody2D


var chicken = null
var randtimer = randi_range(1.0, 5.0)
var SPEED = 150
var min_x = -1840
var max_x = 2350
var min_y = -710
var max_y = 1400
func _ready():
	randmove()
	
	
func _process(delta: float) -> void:
	if chicken != null:
		$AnimatedSprite2D.scale = Vector2(30,30)
	else:
		$AnimatedSprite2D.scale = Vector2(1,1)
	
	
	

	


func _on_chicken_detect_area_area_entered(area: Area2D) -> void:
	if area is Chicken:
		chicken = area
		print("sees chicken")
		
		
		
func randmove():
	while true:
		if chicken == null:
	
			var target = position + Vector2(randi_range(min_x, max_x),randi_range(min_y, max_y))
			while position.distance_to(target) > 5:
				var direction = (Vector2(target)-position).normalized()
				velocity = direction * SPEED
				$AnimatedSprite2D.play("walk")
				flipcheckfox()
				move_and_slide()
				await get_tree().physics_frame
			$AnimatedSprite2D.play("idle")
			await get_tree().create_timer(randtimer).timeout
			print("finished sequence")
			randmove()
	
	
	
func flipcheckfox():
	if velocity.x > 0:
		$AnimatedSprite2D.flip_h = false
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
	
	
		


func _on_chicken_detect_area_area_exited(area: Area2D) -> void:
	if area == chicken:
		chicken = null
