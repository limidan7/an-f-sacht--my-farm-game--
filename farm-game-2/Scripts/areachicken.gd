extends Area2D

class_name Chicken
var chickenmove
@onready var parent = get_parent()
@onready var axe_detect = $"../../../Player/AXE_DETECT"
@onready var animsprite = $"../AnimatedSprite2D"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	chickenmove = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	if area is Player_axe and axe_detect.checking:
		print("is_hit")
		print(parent.name)
		Global.chicken_count -= 1
		get_parent().die()
		$"../AnimatedSprite2D".stop()
		await death_animation()
		
		
		parent.queue_free()
	elif area is Player_axe and axe_detect.checking == false:
		pass
	
func death_animation():
	var degrees = randi_range(0,1)
	if degrees == 1:
		degrees = 90
	elif degrees == 0:
		degrees = -90
	print("death animation should be running")
	var tween = create_tween()
	tween.tween_property(parent, "rotation_degrees", degrees, 0.3)
	tween.parallel().tween_property(animsprite, "modulate.a", 00, 1)
	await tween.finished
