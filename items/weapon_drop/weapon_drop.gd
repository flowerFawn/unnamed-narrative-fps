extends InteractableItem
class_name ItemWeaponDrop

signal add_player_ammo(weapon_type:WeaponInfo, ammo_count:int)
signal unlock_player_weapon(weapon_type:WeaponInfo)

##Weapon which this gives ammo for, and can unlock
@export var weapon:WeaponInfo
##Amount of ammo this weapon gives ammo for. If set to -1 gives a mag worth
@export var ammo_count:int = -1

@export_group("base")
@export var mesh:MeshInstance3D

func _ready() -> void:
	add_player_ammo.connect(SignalCarrier.add_player_ammo_received)
	unlock_player_weapon.connect(SignalCarrier.unlock_player_weapon_received)
	mesh.mesh = weapon.mesh
	super()


func _on_body_entered(body: Node):
	if body is Player:
		unlock_player_weapon.emit(weapon)
		add_player_ammo.emit(weapon, ammo_count)
		queue_free()
	
	
static func create_weapon_drop(given_weapon:WeaponInfo, given_ammo_count:int = -1) -> Node3D:
	var new_weapon_drop:ItemWeaponDrop = load("uid://debk5hg4faih2").instantiate()
	new_weapon_drop.weapon = given_weapon
	new_weapon_drop.ammo_count = given_ammo_count
	return new_weapon_drop
	
	
