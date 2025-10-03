extends CharacterBody3D

@onready var cam_pivot := $CamPivot
@onready var anim_player:AnimationPlayer = $Test.get_node("AnimationPlayer")

@export var speed = 5.0
@export var jump_velocity = 4.5

func _ready() -> void:
	anim_player.play("Walk")

func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		cam_pivot.rotation = lerp(cam_pivot.rotation, rotation, 0.3)
	if Input.is_physical_key_pressed(KEY_ESCAPE):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	cam_pivot.position = position

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_axis("ui_up", "ui_down")
	var input_rot := Input.get_axis("ui_left", "ui_right")
	var direction := (transform.basis * Vector3(0, 0, input_dir)).normalized()
	rotation.y -= input_rot * delta
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)

	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		cam_pivot.rotation.y += event.relative.x / 1000
		cam_pivot.rotation.x -= event.relative.y / 1000
		cam_pivot.rotation.x = clamp(cam_pivot.rotation.x, -1, 0.5)
