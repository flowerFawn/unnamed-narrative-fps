extends Node
class_name SignalCarrierClass

signal heal_player(heal:int)
signal add_player_ammo(weapon_type:WeaponInfo, ammo_count:int)
signal unlock_player_weapon(weapon_type:WeaponInfo)
signal sound_made(source_position:Vector3, loudness:int)



func heal_player_received(heal:int) -> void:
	heal_player.emit(heal)

func add_player_ammo_received(weapon_type:WeaponInfo, ammo_count:int):
	add_player_ammo.emit(weapon_type, ammo_count)

func unlock_player_weapon_received(weapon_type:WeaponInfo):
	unlock_player_weapon.emit(weapon_type)
	
func sound_made_received(source_position:Vector3, loudness:int = 1):
	sound_made.emit(source_position, loudness)
