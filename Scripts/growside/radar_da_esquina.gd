class_name RadarDaEsquina
extends RefCounted

## Fatia 2369: Radar velho na esquina contando o movimento e cada visita rendia prata

const PRECO_radar := 5956
const GORJETA_radar := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_radar)
	comprada = true

static func gorjeta_radar() -> int:
	return GORJETA_radar if comprada else 0
