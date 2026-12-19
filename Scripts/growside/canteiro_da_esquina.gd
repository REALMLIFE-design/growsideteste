class_name CanteiroDaEsquina
extends RefCounted

## Fatia 1674: o canteiro da esquina florava na beira do passeio e a visita que sentava no canteiro da esquina levava o perfume da flor pra casa e cada visita rendia prata

const PRECO_canteiro := 3871
const GORJETA_canteiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteiro)
	comprada = true

static func gorjeta_canteiro() -> int:
	return GORJETA_canteiro if comprada else 0
