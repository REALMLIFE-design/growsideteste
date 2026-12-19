class_name CarrocaDeLenhaDoQuintal
extends RefCounted

## Fatia 2356: carroca de lenha abastecia o fogao e cada visita rendia prata

const PRECO_CARLENHA := 5917
const GORJETA_CARLENHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARLENHA)
	comprada = true

static func gorjeta_carlenha() -> int:
	return GORJETA_CARLENHA if comprada else 0
