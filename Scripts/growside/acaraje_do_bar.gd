class_name AcarajeDoBar
extends RefCounted

## Fatia 1768: o acarajé do bar chegava quentinho da frigideira no balcão e o fregues que provava o acarajé do bar pedia o segundo com pimenta e cada visita rendia prata

const PRECO_acaraje := 4153
const GORJETA_acaraje := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_acaraje)
	comprada = true

static func gorjeta_acaraje() -> int:
	return GORJETA_acaraje if comprada else 0
