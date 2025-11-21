extends Node3D

var menu_scene = preload("res://Scenes/menu_pause.tscn")

func _ready() -> void:
	Data.init_values()
	#for member: PlayerData in Data.team_member:
		#print(member.name)
		#print(member.params)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("menu"):
		get_tree().paused = true
		var sc = menu_scene.instantiate()
		sc.player = Data.team_member[0]
		add_child(sc)
