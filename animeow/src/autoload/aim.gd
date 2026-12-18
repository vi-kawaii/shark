extends Node3D


func check(from: Vector3, to: Vector3, player_from: Vector3) -> bool:
	var player_result: Dictionary

	if player_from:
		player_result = intersect_ray(player_from, to)

	var result := intersect_ray(from, to)

	return !!result or (result and player_result)


func intersect_ray(from: Vector3, to: Vector3) -> Dictionary:
	return get_world_3d().direct_space_state.intersect_ray(PhysicsRayQueryParameters3D.create(from, to))
