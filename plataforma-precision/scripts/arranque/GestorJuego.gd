extends Node

signal estado_cambiado(nuevo_estado: String)

enum Estado { MENU, LISTO, JUGANDO, NIVEL_COMPLETADO, FALLO, PAUSA }

var estado_actual: Estado = Estado.MENU

func cambiar_estado(nuevo: Estado) -> void:
	estado_actual = nuevo
	estado_cambiado.emit(Estado.keys()[nuevo])
