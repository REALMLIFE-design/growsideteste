class_name XicaraDoFiltroDoAdego
extends RefCounted

## Fatia 2915: a xicara do filtro do adego de porcelana rachada era a xicara do dono e a visita que tomou na xicara do filtro se sentiu convidado de honra e cada visita rendia prata

const PRECO_XICARAFILTRO := 7594
const GORJETA_XICARAFILTRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_XICARAFILTRO)
	comprada = true

static func gorjeta_xicarafiltro() -> int:
	return GORJETA_XICARAFILTRO if comprada else 0
