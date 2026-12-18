class_name BarricaDaAdega
extends RefCounted

## Fatia 1770: a barrica da adega descansava o vinho da casa no canto do porão e o fregues que provava da barrica da adega elogiava o corpo do vinho e cada visita rendia prata

const PRECO_barrica := 4159
const GORJETA_barrica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_barrica)
	comprada = true

static func gorjeta_barrica() -> int:
	return GORJETA_barrica if comprada else 0
