class_name RedeDeDescansoDoQuintal
extends RefCounted

## Fatia 1238: a rede de descanso no varal do quintal balancava no vento do campo e a visita deitava cinco minutos e nao queria mais levantar e cada visita rendia prata

const PRECO_REDE := 2575
const GORJETA_REDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REDE)
	comprada = true

static func gorjeta_rede() -> int:
	return GORJETA_REDE if comprada else 0
