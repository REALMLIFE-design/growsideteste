class_name VaralDeRoupasDoQuintal
extends RefCounted

## Fatia 2321: varal de roupas secava ao vento e cada visita rendia prata

const PRECO_VARAROUP := 5812
const GORJETA_VARAROUP := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARAROUP)
	comprada = true

static func gorjeta_vararoup() -> int:
	return GORJETA_VARAROUP if comprada else 0
