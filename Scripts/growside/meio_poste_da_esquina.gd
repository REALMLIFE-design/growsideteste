class_name MeioPosteDaEsquina
extends RefCounted

## Fatia 2169: o meio-poste da esquina marcava a entrada da rua no metal de sempre e cada visita rendia prata

const PRECO_MEIOPOSTE := 5356
const GORJETA_MEIOPOSTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MEIOPOSTE)
	comprada = true

static func gorjeta_meioposte() -> int:
	return GORJETA_MEIOPOSTE if comprada else 0
