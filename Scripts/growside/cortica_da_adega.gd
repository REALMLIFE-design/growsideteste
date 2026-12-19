class_name CorticaDaAdega
extends RefCounted

## Fatia 1700: a cortiça da adega guardava o perfume do vinho na garrafa aberta e o fregues que sentia a cortiça da adega confirmava a bebida de verdade e cada visita rendia prata

const PRECO_cortica := 3949
const GORJETA_cortica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cortica)
	comprada = true

static func gorjeta_cortica() -> int:
	return GORJETA_cortica if comprada else 0
