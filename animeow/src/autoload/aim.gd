extends Node3D


var victim: Character


func character_hit(result: Dictionary) -> bool:
	if not result:
		return false

	if not result.collider is Character:
		return false

	victim = result.collider as Character

	return true


func hit(from: Vector3, to: Vector3) -> Dictionary:
	var result := get_world_3d().direct_space_state.intersect_ray(PhysicsRayQueryParameters3D.create(from, to))

	return result


func hit_with_camera(camera: Camera, marker: Marker3D) -> bool:
	var result := hit(camera.cam.global_position, camera.cam.global_position - camera.cam.global_basis.z * 100.0)

	if not character_hit(result):
		return false

	result = hit(marker.global_position, result.position)

	if not character_hit(result):
		return false

	return true
