class_name MangueiraDeRegarDoQuintal
extends RefCounted

## Fatia 2131: a mangueira de regar chegava até o fundo do quintal molhando a horta de sempre e cada visita rendia prata

const PRECO_MANGREGAR := 5242
const GORJETA_MANGREGAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANGREGAR)
	comprada = true

static func gorjeta_mangregar() -> int:
	return GORJETA_MANGREGAR if comprada else 0
