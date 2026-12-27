class_name AssetSanitario
extends Resource

@export var nodoID: String
@export var textureVuoto: Texture2D
@export var texturePieno: Texture2D
@export var textureSturaUp: Texture2D
@export var textureSturaDown: Texture2D

func getTexture(stato) -> Texture2D:
	match stato:
		"OTTURATO":
			return texturePieno
		"VUOTO":
			return textureVuoto
		"UP":
			return textureSturaUp
		"DOWN":
			return textureSturaDown
		_:
			return textureVuoto
