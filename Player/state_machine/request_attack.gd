extends Node


# rock trow
@export var rock_attack_cost: float = 20


@onready var sm: PlayerStateMachine = get_parent()
@onready var muzzle: Node3D = owner.get_node('Muzzle')
@onready var fireball: PackedScene = preload('res://projectiles/fireball/fireball.tscn')
@onready var shield_component: Node3D = owner.get_node('ShieldComponent')


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('lmb'):
		try_shoot_attack()

	if Input.is_action_just_pressed('rmb'):
		try_rock_attack()

func try_shoot_attack() -> void:
		if sm.shield_state == sm.SHIELD_STATE.overcharge:
			shoot_triple_attack()
		if sm.shield_state == sm.SHIELD_STATE.normal:
			shoot_attack()
	

func shoot_attack() -> void:
		var f: Projectile = fireball.instantiate()

		muzzle.add_child(f)
	
	
func shoot_triple_attack() -> void:
	print('request attack shoot_triple_attack')

	
func try_rock_attack() -> void:
	if sm.shield_state != sm.SHIELD_STATE.overcharge:
		return

	if shield_component.charge < rock_attack_cost:
		return

	rock_attack()


func rock_attack() -> void:
	shield_component.charge -= rock_attack_cost
	print('request attack rock attack')
	pass
