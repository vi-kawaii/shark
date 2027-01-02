extends Node3D

var victim: Character


func dmg_with(weapon: Weapon):
	victim.stats.dmg(weapon.hand.damage)


func character_hit(result: Dictionary) -> bool:
	if not result:
		return false

	if result.collider is Player:
		return false

	if not result.collider is Character:
		return false

	victim = result.collider as Character

	return true


func hit(from: Vector3, to: Vector3, exclude: Array[RID] = []) -> Dictionary:
	var query = PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = exclude

	var result := get_world_3d().direct_space_state.intersect_ray(query)

	return result


func hit_from_perspective_of(camera: Camera, marker: Marker3D, exclude: Array[RID] = []) -> bool:
	var from := camera.cam.global_position as Vector3
	var to := camera.cam.global_position - camera.cam.global_basis.z * 100.0 as Vector3

	var result := hit(from, to, exclude)

	if not character_hit(result):
		return false

	result = hit(marker.global_position, result.position)

	if not character_hit(result):
		return false

	return true
