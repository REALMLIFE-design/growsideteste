class_name RaloDoTanqueDoQuintal
extends RefCounted

## Fatia 1956: o ralo do tanque do quintal engolia a água da roupa com o borbulhar da tarde e a visita que lavava no ralo do tanque do quintal espremia o sabão na pedra do sempre e cada visita rendia prata

const PRECO_ralotanque := 4717
const GORJETA_ralotanque := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ralotanque)
	comprada = true

static func gorjeta_ralotanque() -> int:
	return GORJETA_ralotanque if comprada else 0
