extends CanvasLayer
class_name IngameMenu

##Reference to player
@export var player:Player
##Reference to player weaponhandler
@export var weapon_handler:PlayerWeaponHandler

##Reference to heads up display
@export var hud:HUD
##Reference to pause menu
@export var pause_menu:PauseMenu

func _ready() -> void:
	hud.player = player
	hud.weapon_handler = weapon_handler

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause"):
		pause_menu.toggle_pause()
