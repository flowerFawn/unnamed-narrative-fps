extends Control
class_name HUD

##Reference to player
var player:Player
##Reference to player weaponhandler
var weapon_handler:PlayerWeaponHandler

@export_group("Internal")
##Label that displays hp
@export var hp_label:Label
##Label that shows ammo as x/y
@export var ammo_label:Label
##Label that shows ammo supply
@export var ammo_supply_label:Label
##Label that displays current stamina
@export var stamina_label:Label
##Colour rect that tints the screen red when dead
@export var death_tint:ColorRect

func _process(delta: float) -> void:
	update_hud()

func update_hud() -> void:
	hp_label.text = str(player.current_hp)
	stamina_label.text = "%d" % player.current_stamina
	if weapon_handler.current_weapon.weapon_info.uses_ammo:
		ammo_label.text = str(weapon_handler.current_weapon_ammo) + "/" + str(weapon_handler.current_weapon_max_ammo)
		ammo_supply_label.text = str(weapon_handler.current_weapon_ammo_supply)
	else:
		ammo_label.text = "---"
		ammo_supply_label.text = "---"
	if player.current_hp <= 0:
		death_tint.visible = true
