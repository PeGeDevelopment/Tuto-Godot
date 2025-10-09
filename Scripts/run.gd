extends State
class_name Run_State

func update(_delta: float) -> void:
	var input_dir = owner.input_dir
	var direction: Vector3
	if input_dir:
		direction = (owner.transform.basis * Vector3(0, 0, input_dir)).normalized()
	if direction:
		owner.velocity.x = direction.x * owner.run_speed
		owner.velocity.z = direction.z * owner.run_speed
	else:
		owner.velocity.x = move_toward(owner.velocity.x, 0, owner.run_speed)
		owner.velocity.z = move_toward(owner.velocity.z, 0, owner.run_speed)
