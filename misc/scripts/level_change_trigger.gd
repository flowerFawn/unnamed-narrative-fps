extends Area3D
class_name LevelChangeTrigger


@export var level_to_load_uid:StringName

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
	
func _on_body_entered(body :Node):
	if body is Player:
		load_next_level()
	
	
func load_next_level() -> void:
	get_tree().change_scene_to_file(level_to_load_uid)
