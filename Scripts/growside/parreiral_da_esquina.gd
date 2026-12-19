class_name ParreiralDaEsquina
extends RefCounted

## Fatia 2314: parreiral da esquina que dava uva doce e cada visita rendia prata

const PRECO_PARREIRAL := 5791
const GORJETA_PARREIRAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PARREIRAL)
	comprada = true

static func gorjeta_parreiral() -> int:
	return GORJETA_PARREIRAL if comprada else 0
