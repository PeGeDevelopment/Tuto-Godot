extends Node

enum PARAMS {
	HpMax,
	Atk,
	Def
}

var team_member: Array[PlayerData] = [preload("res://Resources/player_one.tres")]

func init_values() -> void:
	for member: PlayerData in team_member:
		member.hp = member.params[PARAMS.HpMax]
