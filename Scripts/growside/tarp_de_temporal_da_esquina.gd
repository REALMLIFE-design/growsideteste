class_name TarpDeTemporalDaEsquina
extends RefCounted

## Fatia 3800: Tarp de Temporal da Esquina, O tarp de temporal da esquina protegia a banca nos dias de chuva..

const PRECO_TEMPORAL := 9463
const GORJETA_TEMPORAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TEMPORAL)
	comprada = true

static func gorjeta_temporal() -> int:
	return GORJETA_TEMPORAL if comprada else 0
