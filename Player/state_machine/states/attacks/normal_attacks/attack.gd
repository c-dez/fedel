extends NormalAttackState


@onready var hurtbox: Node3D = $Hurtbox
@onready var area: Area3D = $Hurtbox/Area3D


func _process(delta: float) -> void:
	hurtbox.global_position = sm.player.global_position

	rotate_hurtbox(delta)
	

func attack() -> void:
	var list = area.get_overlapping_bodies()
	for item in list:
		if item.is_in_group('enemy'):
			print(item)
	# print(list)


func rotate_hurtbox(delta: float) -> void:
	var input := sm.player.get_input()
	var direction := sm.player.transform.basis * Vector3(
		input.x,
		0.,
		input.y
	)

	if direction.length() < 0.1:
		return

	var target_angle := atan2(
		direction.x, direction.z
	)

	hurtbox.global_rotation.y = lerp_angle(
		hurtbox.global_rotation.y,
		target_angle,
		10 * delta
	)