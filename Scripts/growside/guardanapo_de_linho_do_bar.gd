class_name GuardanapoDeLinhoDoBar
extends RefCounted

## Fatia 3614: Guardanapo de Linho do Bar, O guardanapo de linho do bar acompanhava o prato da visita com elegancia..

const PRECO_LINHO := 9277
const GORJETA_LINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LINHO)
	comprada = true

static func gorjeta_linho() -> int:
	return GORJETA_LINHO if comprada else 0
