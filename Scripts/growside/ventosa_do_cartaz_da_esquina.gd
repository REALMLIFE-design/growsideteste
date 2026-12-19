class_name VentosaDoCartazDaEsquina
extends RefCounted

## Fatia 3510: Ventosa do cartaz, a ventosa do cartaz na esquina segurava o preco na banca e resistia a chuva.

const PRECO_CARTAZ := 9173
const GORJETA_CARTAZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARTAZ)
	comprada = true

static func gorjeta_cartaz() -> int:
	return GORJETA_CARTAZ if comprada else 0
