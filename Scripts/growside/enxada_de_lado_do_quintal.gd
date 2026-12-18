class_name EnxadaDeLadoDoQuintal
extends RefCounted

## Fatia 2756: a enxada de lado do quintal descancava na canteiro depois do meio dia e a visita que pegava a enxada emprestada voltava com a providencia do roçado e cada visita rendia prata

const PRECO_ENXADA := 7117
const GORJETA_ENXADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENXADA)
	comprada = true

static func gorjeta_enxada() -> int:
	return GORJETA_ENXADA if comprada else 0
