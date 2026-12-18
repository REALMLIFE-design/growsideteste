class_name FunilDoDoseDoAdego
extends RefCounted

## Fatia 3110: o funil do dose do adego de lata velha passou a bebida da garrafa grande pro copo da medida e a visita que segurou o funil do dose encheu a rodada sem derramar e cada visita rendia prata

const PRECO_FUNILDOSE := 8179
const GORJETA_FUNILDOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILDOSE)
	comprada = true

static func gorjeta_funildose() -> int:
	return GORJETA_FUNILDOSE if comprada else 0
