extends Resource
class_name PlayerData

@export var name:String
@export var mesh:PackedScene
@export var sprite: Texture2D
@export var params: Dictionary[Data.PARAMS, int] = {
	Data.PARAMS.HpMax:100,
	Data.PARAMS.Atk:10,
	Data.PARAMS.Def:10
}

var hp:int
