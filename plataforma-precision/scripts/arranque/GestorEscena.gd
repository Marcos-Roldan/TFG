extends Node

func cambiar_escena(ruta: String) -> void:
	get_tree().change_scene_to_file(ruta)
