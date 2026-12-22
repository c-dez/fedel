extends Node


## solicita ataque State
var request_next_normal_attack: bool = false
var request_next_heavy_attack: bool = false

# rock trow
@export var rock_attack_cost:float = 20


@onready var sm: PlayerStateMachine = get_parent()
@onready var muzzle: Node3D = owner.get_node('Muzzle')

@onready var shield_component :Node3D = owner.get_node('ShieldComponent')


@onready var fireball: PackedScene = preload('res://fireball/fireball.tscn')

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('lmb'):
		var f: FireBall = fireball.instantiate()

		muzzle.add_child(f)
	if Input.is_action_just_pressed('rmb'):
		try_rock_attack()



func try_rock_attack()->void:
	if sm.shield_state != sm.SHIELD_STATE.overcharge:
		return

	if shield_component.charge < rock_attack_cost:
		return

	rock_attack()


func rock_attack()->void:
	shield_component.charge -= rock_attack_cost
	print('roca')
	pass