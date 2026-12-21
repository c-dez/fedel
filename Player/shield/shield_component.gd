extends Node3D

signal energy_changed(value: float)
@export var max_energy: int = 100
@export var energy_per_hit: int = 20

var energy: int = 0
@onready var shield_visual: MeshInstance3D = $ShieldVisual
@onready var shield_area: Area3D = $ShieldArea

var shield_active: bool = false


func _ready() -> void:
	shield_area.connect('area_entered', _on_shield_area_enter)

	
func _process(_delta: float) -> void:
	# crear tween
	# print(shield_area.monitoring)
	shield_active = Input.is_action_pressed('rmb')
	shield_visual.visible = shield_active
	shield_area.monitoring = shield_active
	shield_area.monitorable = shield_active


func _on_shield_area_enter(proyectile: Area3D):
	if shield_active == false:
		return

	energy = mini(
		energy + energy_per_hit,
		max_energy
	)
	energy_changed.emit(energy)
	proyectile.call_deferred('queue_free')
	pass