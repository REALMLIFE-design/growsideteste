class_name QuadroDoBar
extends RefCounted

## Fatia 2273: quadro do bar de time que jamais sobe e cada visita rendia prata

const PRECO_QUADRO := 5668
const GORJETA_QUADRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADRO)
	comprada = true

static func gorjeta_quadro() -> int:
	return GORJETA_QUADRO if comprada else 0
