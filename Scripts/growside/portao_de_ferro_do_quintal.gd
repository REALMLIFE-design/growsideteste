class_name PortaoDeFerroDoQuintal
extends RefCounted

## Fatia 2301: portao de ferro que anunciava a chegada e cada visita rendia prata

const PRECO_PORTAO := 5752
const GORJETA_PORTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAO)
	comprada = true

static func gorjeta_portao() -> int:
	return GORJETA_PORTAO if comprada else 0
