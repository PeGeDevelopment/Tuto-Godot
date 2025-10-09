extends CharacterBody3D

@onready var cam_pivot := $CamPivot
@onready var anim_player:AnimationPlayer = $Test.get_node("AnimationPlayer")
@onready var state_machine := $StateMachine

@export var speed = 5.0
@export var run_speed = 8.0 #Ajouter la vitesse de course
@export var jump_velocity = 4.5

var input_dir
var input_rot

func _ready() -> void:
	state_machine.connect("state_changed", _on_state_machine_state_changed)

func _process(delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		cam_pivot.rotation = lerp(cam_pivot.rotation, rotation, 0.3)
	if Input.is_physical_key_pressed(KEY_ESCAPE):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	cam_pivot.position = position

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		# Ajouter le passage au state "Idle_Jump" si le joueur n'est plus au sol et ne joue pas l'animation de saut
		if state_machine.get_state_name() != "Start_Jump":
			state_machine.set_state("Idle_Jump")
		velocity += get_gravity() * delta


	input_dir = Input.get_axis("ui_up", "ui_down")
	input_rot = Input.get_axis("ui_left", "ui_right")
	if state_machine.get_state_name() != "Start_Jump":
		if input_dir != 0 && is_on_floor() && !Input.is_action_pressed("run"):
			state_machine.set_state("Walk")
		elif input_dir != 0 && is_on_floor() && Input.is_action_pressed("run"):
			state_machine.set_state("Run")
		elif input_dir == 0 && input_rot == 0 && is_on_floor():
			state_machine.set_state("Idle")
		elif input_rot != 0 && is_on_floor() && input_dir == 0:
			match input_rot:
				-1.0: state_machine.set_state("Turn_Left")
				1.0: state_machine.set_state("Turn_Right")
	rotation.y -= input_rot * delta
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		state_machine.set_state("Start_Jump")


	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		cam_pivot.rotation.y += event.relative.x / 1000
		cam_pivot.rotation.x -= event.relative.y / 1000
		cam_pivot.rotation.x = clamp(cam_pivot.rotation.x, -1, 0.5)

func animation() -> void:
	var state_name: String = state_machine.get_state_name()
	if anim_player.has_animation(state_name):
		anim_player.play(state_name)

func _on_state_machine_state_changed(state) -> void:
	animation()
