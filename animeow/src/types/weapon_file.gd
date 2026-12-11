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
