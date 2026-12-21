extends Node


@onready var shield_visual: MeshInstance3D = owner.get_node('ShieldVisual')

var shield_active: bool = false

func _process(_delta: float) -> void:
	shield_active = Input.is_action_pressed('rmb')
	shield_visual.visible = shield_active