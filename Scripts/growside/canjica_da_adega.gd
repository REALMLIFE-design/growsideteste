class_name CanjicaDaAdega
extends RefCounted

## Fatia 1815: a canjica da adega saía quentinha na caneca do inverno e o fregues que tomava a canjica da adega pedia o canudo de canela pra polvilhar e cada visita rendia prata

const PRECO_canjica := 4294
const GORJETA_canjica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canjica)
	comprada = true

static func gorjeta_canjica() -> int:
	return GORJETA_canjica if comprada else 0
