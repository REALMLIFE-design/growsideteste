class_name RegadorDeLataDaAdega
extends RefCounted

## Fatia 2365: regador de lata molhava a horta da adega e cada visita rendia prata

const PRECO_REGADOR := 5944
const GORJETA_REGADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REGADOR)
	comprada = true

static func gorjeta_regador() -> int:
	return GORJETA_REGADOR if comprada else 0
