class_name PortaoNovoDoQuintal
extends RefCounted

## Fatia 1276: o portão novo de ferro pintado de azul do quintal não rangia mais e a visita entrava sem anunciar e sem susto e cada visita rendia prata

const PRECO_PORTAO := 2677
const GORJETA_PORTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAO)
	comprada = true

static func gorjeta_portao() -> int:
	return GORJETA_PORTAO if comprada else 0
