extends State

@onready var sm:PlayerStateMachine = get_parent()
@onready var fireball:PackedScene = preload('res://fireball/fireball.tscn')

# @onready var muzzle = sm.player.camera
var muzzle:Node3D
func _ready() -> void:
	await owner.ready
	muzzle = sm.player.camera.get_node('Muzzle')

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed('normal_attack'):
		# print('shoot')
		var f:FireBall = fireball.instantiate()
		muzzle.add_child(f)
		# TODO: para no obstruir la vista de el jugador muzzle debe de ir mas abajo de la camara y hay que ajustar la direccion de la bala al detectar enemigo con un raycast
