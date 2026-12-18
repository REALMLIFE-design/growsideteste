class_name SolDaManhaDoQuintal
extends RefCounted

## Fatia 1901: o sol da manhã do quintal batia primeiro no tanque de lavar e a visita que sentava no sol da manhã do quintal aproveitava o calor pra secar a conversa e cada visita rendia prata

const PRECO_solmanha := 4552
const GORJETA_solmanha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_solmanha)
	comprada = true

static func gorjeta_solmanha() -> int:
	return GORJETA_solmanha if comprada else 0
