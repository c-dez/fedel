extends NormalAttackState


@onready var hurtbox: Node3D = $Hurtbox
@onready var area: Area3D = $Hurtbox/Area3D

var direction := Vector3.ZERO

func _process(_delta: float) -> void:
	hurtbox.global_position = sm.player.global_position

	
func enter() -> void:
	super.enter()
	direction = Vector3(
		- sm.player.camera.global_transform.basis.z
	)


func process(_delta: float) -> void:
	sm.player.rotate_skin_towards_direction(direction, 20., _delta)


func attack() -> void:
	rotate_hurtbox()

	var list = area.get_overlapping_bodies()
	for item in list:
		if item.is_in_group('enemy'):
			print(item)
	# print(list)


func rotate_hurtbox() -> void:
	var _direction := Vector3(
		- sm.player.camera.global_transform.basis.z
		
	)
	var target_angle := atan2(
		_direction.x, _direction.z
	)

	hurtbox.global_rotation.y = target_angle