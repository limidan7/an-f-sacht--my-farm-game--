extends ProgressBar

@onready var Staminanode = $"../../Player/Stamina"
var sb = StyleBoxFlat.new()

func _ready() -> void:
	add_theme_stylebox_override("fill", sb)
	sb.set_corner_radius_all(8)

func _process(delta: float) -> void:
	value = Global.stamina
	regenred()

func regenred():
	if Staminanode.regencap:
		sb.bg_color = Color(1,0,0,0.5)
	else:
		sb.bg_color = Color(1,1,1,0.5)
