class_name FliperamaDoBar
extends RefCounted

## Fatia 1244: o fliperama no canto do bar puxava fila de quem queria bater o recorde do galo e a visita ficava jogando ate tarde e cada visita rendia prata

const PRECO_FLIPERAMA := 2593
const GORJETA_FLIPERAMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLIPERAMA)
	comprada = true

static func gorjeta_fliperama() -> int:
	return GORJETA_FLIPERAMA if comprada else 0
