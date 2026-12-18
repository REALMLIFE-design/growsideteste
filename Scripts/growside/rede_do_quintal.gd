class_name RedeDoQuintal
extends RefCounted

## Fatia 1756: a rede do quintal descansava entre os pés da jabuticabeira no fundo e a visita que deitava na rede do quintal ficava a tarde toda na sombra e cada visita rendia prata

const PRECO_rede := 4117
const GORJETA_rede := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rede)
	comprada = true

static func gorjeta_rede() -> int:
	return GORJETA_rede if comprada else 0
