class_name LuvaDoCobradorDoPonto
extends RefCounted

## Fatia 3067: a luva do cobrador do ponto de sola gasta segurava a moeda quente da virada da tarde e a visita que achou a luva do cobrador devolveu com o troco inteiro dentro e cada visita rendia prata

const PRECO_LUVACOBRADOR := 8050
const GORJETA_LUVACOBRADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUVACOBRADOR)
	comprada = true

static func gorjeta_luvacobrador() -> int:
	return GORJETA_LUVACOBRADOR if comprada else 0
