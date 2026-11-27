class_name Player
extends Entity

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const SENSITIVITY = 0.03
const MAX_ANGLE = deg_to_rad(50)
const DEFAULT_FOV = 80
const AIMING_FOV = 30
@onready var pivot: Node3D = $Pivot
@onready var spring: SpringArm3D = $Pivot/SpringArm
@onready var camera: Camera3D = $Pivot/SpringArm/Camera

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var direction := (pivot.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func _unhandled_input(event: InputEvent):
	if event is InputEventMouseMotion:
		pivot.rotate_y(-event.relative.x * SENSITIVITY)
		
		spring.rotate_x(-event.relative.y * SENSITIVITY)
		spring.rotation.x = clamp(spring.rotation.x, -MAX_ANGLE, MAX_ANGLE)
	
	if event.is_action_pressed("aim"):
		camera.fov = AIMING_FOV
	elif event.is_action_released("aim"):
		camera.fov = DEFAULT_FOV
