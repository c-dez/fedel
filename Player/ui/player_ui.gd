extends CanvasLayer

@onready var power_bar: ProgressBar = $MarginContainer/VBoxContainer/ProgressBar

func _ready() -> void:
	owner.get_node('ShieldComponent').connect('energy_changed',update_power)

	
func update_power(value: int) -> void:
	power_bar.value = clampi(value, 0, 100)
