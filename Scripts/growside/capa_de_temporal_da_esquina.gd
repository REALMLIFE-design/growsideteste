class_name CapaDeTemporalDaEsquina
extends RefCounted

## Fatia 3820: Capa de Temporal da Esquina, A capa de temporal da esquina protegia a banca nos dias de chuva..

const PRECO_TEMPORAL := 9483
const GORJETA_TEMPORAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TEMPORAL)
	comprada = true

static func gorjeta_temporal() -> int:
	return GORJETA_TEMPORAL if comprada else 0
