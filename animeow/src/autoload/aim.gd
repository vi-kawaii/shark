extends Node3D


func hit(from: Vector3, to: Vector3) -> bool:
	var r := get_world_3d().direct_space_state.intersect_ray(PhysicsRayQueryParameters3D.create(from, to))

	if not r:
		return false

	return r.collider is Character
