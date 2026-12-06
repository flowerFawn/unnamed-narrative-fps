extends Weapon
class_name WeaponGun


var bullet_trail_mesh:BoxMesh
var active_trails:Array[MeshInstance3D]

func setup() -> void:
	var trail_material:StandardMaterial3D
	bullet_trail_mesh = BoxMesh.new()
	bullet_trail_mesh.size = Vector3(0.05, 0.05, weapon_info.range)
	trail_material = StandardMaterial3D.new()
	trail_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	trail_material.albedo_color = Color(1, 1, 1, 0.5)
	bullet_trail_mesh.material = trail_material
	
	super()

func _shoot() -> void:
	var ray:RayCast3D = create_ray()
	get_tree().root.add_child(ray)
	ray.global_position = global_position
	ray.target_position = -global_basis.z.normalized() * weapon_info.range
	ray.force_raycast_update()
	if ray.is_colliding():
		var target:PhysicsBody3D = ray.get_collider()
		attempt_hit(target)
		if not target.is_in_group(&"damagable"):
			_decal_visual(ray.get_collision_point(), weapon_info.weapon_decal, global_rotation + Vector3(PI / 2, 0, 0))
	ray.queue_free()
	make_sound(weapon_info.weapon_loudness)

func _shot_visuals() -> void:
	var trail_instance:MeshInstance3D = MeshInstance3D.new()
	var trail_tween:Tween = create_tween()
	trail_instance.mesh = bullet_trail_mesh.duplicate()
	trail_instance.mesh.material = bullet_trail_mesh.material.duplicate() #so it can be faded out
	if not is_inside_tree():
		return
	get_tree().current_scene.add_child(trail_instance)
	trail_instance.global_position = global_position
	trail_instance.global_basis = global_basis
	trail_instance.global_position += -global_basis.z.normalized() * weapon_info.range / 2
	active_trails.append(trail_instance)
	trail_tween.tween_property(trail_instance.mesh.material, "albedo_color", Color(1, 1, 1, 0), weapon_info.visual_effect_time)
	await trail_tween.finished
	active_trails.erase(trail_instance) #probably ungodly inefficient and should be optimised
	#TODO: maybe change the append and erase into using specific indexes and note which are clear?
	trail_instance.queue_free()
	
	
func cleanup() -> void:
	for trail:MeshInstance3D in active_trails:
		trail.queue_free()
