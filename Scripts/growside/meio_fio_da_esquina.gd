class_name MeioFioDaEsquina
extends RefCounted

## Fatia 2129: o meio-fio da esquina ajeitava o sentar da rua no fim da calçada e cada visita rendia prata

const PRECO_MEIOFIO := 5236
const GORJETA_MEIOFIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MEIOFIO)
	comprada = true

static func gorjeta_meiofio() -> int:
	return GORJETA_MEIOFIO if comprada else 0
