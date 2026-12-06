extends Button
class_name SceneLoadButton

@export_file var scene_to_load_uid:String

func _ready() -> void:
	pressed.connect(load_scene)
	
	
func load_scene() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(scene_to_load_uid)
