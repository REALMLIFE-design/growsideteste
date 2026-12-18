class_name MesaDeFeiraDaAdega
extends RefCounted

## Fatia 2205: a mesa de feira da adega expunha o fardo da semana e cada visita rendia prata

const PRECO_MESAFEIRA := 5464
const GORJETA_MESAFEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESAFEIRA)
	comprada = true

static func gorjeta_mesafeira() -> int:
	return GORJETA_MESAFEIRA if comprada else 0
