class_name RedeDeDescansoDaAdega
extends RefCounted

## Fatia 1335: a rede pendurada no alpendre da adega era a sesta da tarde de domingo e o fregues que cochilava nela acordava com a rodada servida e cada visita rendia prata

const PRECO_REDE := 2854
const GORJETA_REDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REDE)
	comprada = true

static func gorjeta_rede() -> int:
	return GORJETA_REDE if comprada else 0
