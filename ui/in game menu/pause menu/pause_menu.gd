extends Control
class_name PauseMenu

func toggle_pause() -> void:
	if not visible:
		pause()
	else:
		unpause()


func pause() -> void:
	visible = true
	get_tree().paused = visible
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func unpause() -> void:
	visible = false
	get_tree().paused = visible
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
