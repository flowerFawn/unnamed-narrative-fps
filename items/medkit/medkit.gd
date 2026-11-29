extends InteractableItem
class_name ItemMedkit

signal heal_player

##Amount this medkit will heal for
@export var heal_value:int

func _ready() -> void:
	heal_player.connect(SignalCarrier.heal_player_received)
	super()


func _on_body_entered(body: Node) -> void:
	if body is Player:
		heal_player.emit(heal_value)
		queue_free()
