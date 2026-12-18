class_name RaloDaAdega
extends RefCounted

## Fatia 2700: o ralo da adega levava o gelo derretido do balde e a visita que resfriava a garrafa na varanda do ralo ficava para a prosa e cada visita rendia prata

const PRECO_RALO := 6949
const GORJETA_RALO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RALO)
	comprada = true

static func gorjeta_ralo() -> int:
	return GORJETA_RALO if comprada else 0
