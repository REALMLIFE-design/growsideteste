class_name PlacaDeEstacionarDaEsquina
extends RefCounted

## Fatia 2144: a placa de estacionar da esquina organizava o carro na vaga de sempre e cada visita rendia prata

const PRECO_PLACESTA := 5281
const GORJETA_PLACESTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLACESTA)
	comprada = true

static func gorjeta_placesta() -> int:
	return GORJETA_PLACESTA if comprada else 0
