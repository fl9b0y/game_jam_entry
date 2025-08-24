extends CharacterBody3D
@onready var head: Node3D = $head
@onready var camera_3d: Camera3D = $head/Camera3D
var speed 

const WALK_SPEED = 5.0
const RUN_SPEED = 10.0

const JUMP_VELOCITY = 6
const SENSITIVITY = 0.003

const ORI_FOV = 75
const RUN_FOV = 1.5 # multiply with speed and add to base 
#bobbing variables 
const BOB_FREQ = 2.0 # number of head bobs
const BOB_AMP = 0.08 # how high you want the headbob to be 
var t_bob  = 0.0 # where in the sine wave do you want to begin 

func _ready() :
	#this makes it so that the cursor is not visible 
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

#rotating camera  
func _unhandled_input(event: InputEvent):#this is called whenever the player does anything like pressing a button so its listening always 
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x *SENSITIVITY) # move head horizonatally and uses the relative x position relative to the previous position 
		camera_3d.rotate_x(-event.relative.y*SENSITIVITY) # move camera vertically # rotate is telling it to rotate by a certain amount 
		rotate_y(-event.relative.x*SENSITIVITY)
		camera_3d.rotation.x = clamp(camera_3d.rotation.x,deg_to_rad(-48),deg_to_rad(60)) # this puts a limit on how much you can rotate min and max
	
		
# rotation is like saying hey whats the rotation right now 
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "walk", "walk_back")
	var direction := (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized() #input_dir.x is just what was pressed 
	#normalized makes sure the final result is a inbetween zero and 1 
	
	if Input.is_action_pressed("run") and is_on_floor():
		speed = RUN_SPEED
		
	else:
		speed = WALK_SPEED
		
	if is_on_floor():
		if direction:
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
		else:
			#adding friction 
			velocity.x = lerp(velocity.x,direction.x *speed,delta*10.) #inertia so that you dont just stop while you are in the air 
			velocity.z = lerp(velocity.z,direction.z *speed,delta*10.)
		
	else:
		velocity.x = lerp(velocity.x,direction.x *speed,delta*4.) #inertia so that you dont just stop while you are in the air 
		velocity.z = lerp(velocity.z,direction.z *speed,delta*4.)
		
	# head bob 
	t_bob += delta*velocity.length() * float(is_on_floor()) # increases bobs when you are walking #why multiply 
	camera_3d.transform.origin = _headbob(t_bob) #changes position of the camera 
	
	#FOV 
	var velocity_clamped = clamp(velocity.length(),0.5,RUN_SPEED*2)
	var target_fov = ORI_FOV + RUN_FOV * velocity_clamped
	camera_3d.fov = lerp(camera_3d.fov,target_fov,delta*2.)
	
	move_and_slide()


func _headbob(time)->Vector3:
	var pos = Vector3.ZERO
	pos.y = sin(time * BOB_FREQ)*BOB_AMP
	pos.x = cos(time * BOB_FREQ/2)*BOB_AMP
	return pos
