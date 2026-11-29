extends Node3D
class_name PlayerWeaponHandler
##Handles weapons for the player. This includes attempting to shoot from input,
##and keeping them as children to keep their position the same as the player's


@export var weapon_mesh:MeshInstance3D

##The index of the current weapon, in the list of children
var current_weapon_index:int:
	get:
		return current_weapon_index
	set(value):
		if value < weapons.size():
			if weapon_unlocks[value]:
				current_weapon_index = value
				current_weapon = weapons[current_weapon_index]
				weapon_mesh.mesh = current_weapon.weapon_info.mesh
##Reference to the currently current weapon
var current_weapon:Weapon

var weapons:Array[Weapon]

var weapon_ammo_supplies:Array[int]

var weapon_unlocks:Array[bool]


var current_weapon_ammo:int:
	get():
		return current_weapon.current_ammo

var current_weapon_max_ammo:int:
	get():
		return current_weapon.weapon_info.mag_size
		
var current_weapon_ammo_supply:int:
	get():
		return weapon_ammo_supplies[current_weapon_index]

func _ready() -> void:
	weapons.assign(get_children(false))
	weapon_ammo_supplies.resize(weapons.size())
	weapon_unlocks.resize(weapons.size())
	weapon_unlocks[0] = true
	current_weapon_index = 0
	SignalCarrier.add_player_ammo.connect(add_ammo)
	SignalCarrier.unlock_player_weapon.connect(trigger_weapon_unlock)

func _physics_process(delta: float) -> void:
	#if click is held down
	if Input.is_action_pressed("Shoot"):
		#attempt shoot if held down at all and full auto
		if current_weapon.weapon_info.auto_mode == Weapon.AutoMode.FULL:
			attempt_shoot()
		#attempt shoot if just pressed and semi auto
		elif Input.is_action_just_pressed("Shoot"):
			attempt_shoot()
	if Input.is_action_just_pressed("Reload"):
		#attempts reload
		#if reload is successful takes away the ammo put into the weapon from total ammo supply
		if attempt_reload(mini(current_weapon.weapon_info.mag_size, weapon_ammo_supplies[current_weapon_index])):
			weapon_ammo_supplies[current_weapon_index] -= mini(current_weapon.weapon_info.mag_size, weapon_ammo_supplies[current_weapon_index])

##Finds the first weapon with the same name in the players weapons
##and returns the index.
##This is based on the name attribute of the weapon info,
##so enemy_sniper would give the index of the player's player_sniper.
##This is intended.
##If there is no weapons with the same name, returns -1
func get_index_from_weapon(given_weapon_info:WeaponInfo) -> int:
	for i in range(0, weapons.size() - 1):
		if weapons[i].weapon_info.name == given_weapon_info.name:
			return i
	return -1

##Adds ammo to the weapon the player is using with the same
##name as the given_weapon
func add_ammo(given_weapon:WeaponInfo, ammo_count:int = -1):
	var weapon_index:int = get_index_from_weapon(given_weapon)
	if ammo_count == -1:
		ammo_count = given_weapon.mag_size
	if weapon_index != -1:
		weapon_ammo_supplies[weapon_index] += ammo_count
	
	
##if there is a locked player weapon with the name of given weapon,
##unlocks said weapon
func trigger_weapon_unlock(given_weapon:WeaponInfo):
	var weapon_index:int = get_index_from_weapon(given_weapon)
	if weapon_index != -1:
		weapon_unlocks[weapon_index] = true
	

##Calls to attempt a shot in the weapon. If the weapon is on cooldown, this will
##not shoot
func attempt_shoot() -> void:
	current_weapon.attempt_shoot()
	
func attempt_reload(ammo_used:int = -1) -> bool:
	return current_weapon.attempt_reload(ammo_used)


func _unhandled_input(event: InputEvent) -> void:
	var new_index:int
	if event.is_pressed() and event.as_text().is_valid_int():
		new_index = int(event.as_text())
		if new_index == 0:
			new_index = 10
		new_index -= 1
		current_weapon_index = new_index
		
