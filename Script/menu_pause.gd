extends CanvasLayer

@onready var panel: Panel = $Panel
@onready var name_label:= $Panel/MarginContainer/VBoxContainer/NameLabel
@onready var face_sprite: TextureRect = $Panel/MarginContainer/VBoxContainer/HBoxContainer/FaceSprite
@onready var hp_label: Label = $Panel/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/HpLabel
@onready var atk_label: Label = $Panel/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/AtkLabel
@onready var def_label: Label = $Panel/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/DefLabel

var player:PlayerData
var tween: Tween


func _ready() -> void:
	panel.scale = Vector2.ZERO
	_update_values()
	tween = create_tween()
	tween.tween_property(panel,"scale",Vector2.ONE,0.3).set_trans(Tween.TRANS_CUBIC)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		_close()

func _close() -> void:
	get_tree().paused = false
	if tween.is_running(): tween.kill()
	tween = create_tween().set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	tween.tween_property(panel,"scale",Vector2.ZERO,0.3).set_trans(Tween.TRANS_CUBIC)
	tween.tween_callback(queue_free)

func _update_values() -> void:
	name_label.text = player.name
	face_sprite.texture = player.sprite
	var hp_text: String = str(player.hp) + " / " + str(player.params[Data.PARAMS.HpMax])
	hp_label.text = hp_text
	atk_label.text = str(player.params[Data.PARAMS.Atk])
	def_label.text = str(player.params[Data.PARAMS.Def])
