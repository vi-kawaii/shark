extends Resource

class_name WeaponFile

enum Type {
	PISTOL,
	RIFLE,
	SNIPER,
}
@export var type: Type

@export var name: String
@export var clip: int
@export var damage: int

@export var ammo: int

@export var reload_time: float
@export var shoot_time: float

@export var spent: int

@export var reserve: int:
	get():
		return ammo - in_clip

@export var in_clip: int:
	get():
		return min(clip - spent, ammo)

@export var no_ammo: bool:
	get():
		return ammo <= 0

@export var no_reserve: bool:
	get():
		return reserve <= 0

@export var clip_empty: bool:
	get():
		return spent >= clip
