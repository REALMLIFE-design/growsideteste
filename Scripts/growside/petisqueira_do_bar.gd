class_name PetisqueiraDoBar
extends RefCounted

## Fatia 2353: petisqueira quentinha no meio da mesa e cada visita rendia prata

const PRECO_PETISQ := 5908
const GORJETA_PETISQ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PETISQ)
	comprada = true

static func gorjeta_petisq() -> int:
	return GORJETA_PETISQ if comprada else 0
