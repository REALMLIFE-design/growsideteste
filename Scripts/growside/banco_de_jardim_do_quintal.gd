class_name BancoDeJardimDoQuintal
extends RefCounted

## Fatia 2256: banco de jardim que recebia as conversas demoradas e cada visita rendia prata

const PRECO_BANCOJARD := 5617
const GORJETA_BANCOJARD := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOJARD)
	comprada = true

static func gorjeta_bancojard() -> int:
	return GORJETA_BANCOJARD if comprada else 0
