extends CharacterBody3D

@onready var cam_pivot := $CamPivot
@onready var anim_player:= $AnimationPlayer
@onready var anim_tree:= $AnimationTree

@export var speed = 5.0
@export var jump_velocity = 4.5

var is_jumping: bool
var input_dir: float:
	get():
		return Input.get_axis("ui_down", "ui_up")
var is_runing: bool:
	get():
		return Input.is_action_pressed("run")
var input_rot: float:
	get():
		return Input.get_axis("ui_left", "ui_right")

func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		cam_pivot.rotation = lerp(cam_pivot.rotation, Vector3.ZERO, 0.3)
	if Input.is_physical_key_pressed(KEY_ESCAPE):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	var current_rot = get_quaternion()
	velocity.x = (current_rot.normalized() * anim_tree.get_root_motion_position() / delta).x
	velocity.z = (current_rot.normalized() * anim_tree.get_root_motion_position() / delta).z

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		is_jumping = false
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		jump()
	rotation.y -= input_rot * delta
	walk_run()
	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		cam_pivot.rotation.y += event.relative.x / 1000
		cam_pivot.rotation.x -= event.relative.y / 1000
		cam_pivot.rotation.x = clamp(cam_pivot.rotation.x, -0.5, 0.5)
		cam_pivot.rotation.y = clamp(cam_pivot.rotation.y, -0.5, 0.5)

func jump() -> void:
	is_jumping = true
	await get_tree().create_timer(0.5).timeout
	velocity.y = jump_velocity

func walk_run() -> void:
	if is_runing:
		anim_tree.set("parameters/StateMachine/Walk_Run/blend_position", Vector2(lerp(anim_tree["parameters/StateMachine/Walk_Run/blend_position"].x, 1.0, 0.05), input_dir))
	else :
		anim_tree.set("parameters/StateMachine/Walk_Run/blend_position", Vector2(lerp(anim_tree["parameters/StateMachine/Walk_Run/blend_position"].x, -1.0, 0.05), input_dir))
