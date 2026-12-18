class_name PortaoDoQuintal
extends RefCounted

## Fatia 2171: o portão do quintal recebia o morador na dobradiça de sempre e cada visita rendia prata

const PRECO_PORTAO := 5362
const GORJETA_PORTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAO)
	comprada = true

static func gorjeta_portao() -> int:
	return GORJETA_PORTAO if comprada else 0
