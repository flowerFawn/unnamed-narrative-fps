extends Item
class_name InteractableItem

##area that this item is triggered by
@export var area:Area3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area.body_entered.connect(_on_body_entered)
	area.set_collision_mask_value(2, true)

func _on_body_entered(body:Node3D):
	pass
