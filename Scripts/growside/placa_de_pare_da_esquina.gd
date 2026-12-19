class_name PlacaDePareDaEsquina
extends RefCounted

## Fatia 2134: a placa de pare da esquina mandava o carro parar no cruzamento de sempre e cada visita rendia prata

const PRECO_PLAPARE := 5251
const GORJETA_PLAPARE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLAPARE)
	comprada = true

static func gorjeta_plapare() -> int:
	return GORJETA_PLAPARE if comprada else 0
