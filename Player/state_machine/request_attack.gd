extends Node


## solicita ataque State
var request_next_normal_attack: bool = false
var request_next_heavy_attack: bool = false
@onready var sm: PlayerStateMachine = get_parent()
@onready var muzzle: Node3D = owner.get_node('Muzzle')


@onready var fireball: PackedScene = preload('res://fireball/fireball.tscn')

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('lmb'):
		var f: FireBall = fireball.instantiate()

		muzzle.add_child(f)
