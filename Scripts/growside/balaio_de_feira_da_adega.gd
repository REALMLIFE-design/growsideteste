class_name BalaioDeFeiraDaAdega
extends RefCounted

## Fatia 2190: o balaio de feira da adega trouxe o tempero da semana e cada visita rendia prata

const PRECO_BALAIO := 5419
const GORJETA_BALAIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALAIO)
	comprada = true

static func gorjeta_balaio() -> int:
	return GORJETA_BALAIO if comprada else 0
