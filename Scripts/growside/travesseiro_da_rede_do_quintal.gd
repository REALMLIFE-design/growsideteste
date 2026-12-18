class_name TravesseiroDaRedeDoQuintal
extends RefCounted

## Fatia 2231: travesseiro da rede que embalava o sono do quinao e cada visita rendia prata

const PRECO_TRAVREDE := 5542
const GORJETA_TRAVREDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRAVREDE)
	comprada = true

static func gorjeta_travrede() -> int:
	return GORJETA_TRAVREDE if comprada else 0
