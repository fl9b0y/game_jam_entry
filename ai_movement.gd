extends CharacterBody3D
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D

@onready var character_body_3d: CharacterBody3D = $".."







	
		
func _physics_process(delta: float) -> void:
	var distance = global_position.distance_to(character_body_3d.position) #gets distance to the player 
	var stop_distance = 0
	if distance> stop_distance:
		navigation_agent_3d.set_target_position(character_body_3d.position+Vector3(0.80,0.80,0.80))
	else:
		navigation_agent_3d.velocity =Vector3.ZERO

	var destination = navigation_agent_3d.get_next_path_position()
	var local_destination = destination - global_position
	var direction = local_destination.normalized()
	
	velocity = direction * 5.0
	move_and_slide()
