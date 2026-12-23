extends Node3D


@onready var fireball:PackedScene = preload('res://projectiles/fireball/fireball.tscn')
@onready var timer = $Timer
@onready var origin = $Origin


func _ready() -> void:
	timer.connect('timeout', _on_timer_timeout)
func _process(_delta: float) -> void:
	pass

func _on_timer_timeout():
	timer.start()
	var f = fireball.instantiate()
	origin.add_child(f)
