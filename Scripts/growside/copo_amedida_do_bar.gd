class_name CopoAmedidaDoBar
extends RefCounted

## Fatia 2368: Copo a medida atrás do balcao do bar e cada visita rendia prata

const PRECO_copoam := 5953
const GORJETA_copoam := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_copoam)
	comprada = true

static func gorjeta_copoam() -> int:
	return GORJETA_copoam if comprada else 0
