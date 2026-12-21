extends CanvasLayer

@onready var power_bar: ProgressBar = $MarginContainer/VBoxContainer/ProgressBar


func update_power(value: int) -> void:
	power_bar.value = clampi(value, 0, 100)