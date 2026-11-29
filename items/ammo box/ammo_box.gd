extends InteractableItem
class_name ItemAmmoBox

signal add_player_ammo(weapon_type:WeaponInfo, ammo_count:int)

##Weapon this ammo box will give ammo for. Based on name attribute.
@export var weapon_type:WeaponInfo
##Amount of ammo this ammo box will give
@export var ammo_count:int

func _ready() -> void:
	add_player_ammo.connect(SignalCarrier.add_player_ammo_received)
	super()

func _on_body_entered(body: Node) -> void:
	if body is Player:
		add_player_ammo.emit(weapon_type, ammo_count)
		queue_free()
