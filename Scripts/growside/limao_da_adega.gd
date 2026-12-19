class_name LimãoDaAdega
extends RefCounted

## Fatia 1645: o limão da adega cortava a dose da caipirinha do balcão e o fregues que pedia o limão da casa garantia a rodada mais gelada e cada visita rendia prata

const PRECO_limao := 3784
const GORJETA_limao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_limao)
	comprada = true

static func gorjeta_limao() -> int:
	return GORJETA_limao if comprada else 0
