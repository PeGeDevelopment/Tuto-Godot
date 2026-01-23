extends CanvasLayer

@onready var panel: Panel = $Panel
@onready var name_label:= $Panel/MarginContainer/VBoxContainer/NameLabel
@onready var face_sprite: TextureRect = $Panel/MarginContainer/VBoxContainer/HBoxContainer/FaceSprite
@onready var hp_label: Label = $Panel/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/HpLabel
@onready var atk_label: Label = $Panel/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/AtkLabel
@onready var def_label: Label = $Panel/MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/DefLabel
@onready var stats_container: MarginContainer = $Panel/MarginContainer
@onready var inventory_container: MarginContainer = $Panel/MarginContainer2
@onready var options_container: MarginContainer = $Panel/MarginContainer3
@onready var tab_dict:= {
	0:stats_container,
	1:inventory_container,
	2:options_container,
}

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


func _on_tab_bar_tab_clicked(tab: int) -> void:
	for index:int in tab_dict.keys():
		if index == tab:
			tab_dict[index].show()
		else:
			tab_dict[index].hide()
