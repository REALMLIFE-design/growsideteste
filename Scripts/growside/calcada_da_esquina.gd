class_name CalcadaDaEsquina
extends RefCounted

## Fatia 2344: calcada nova da esquina sem buraco e cada visita rendia prata

const PRECO_CALCADA := 5881
const GORJETA_CALCADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CALCADA)
	comprada = true

static func gorjeta_calcada() -> int:
	return GORJETA_CALCADA if comprada else 0
