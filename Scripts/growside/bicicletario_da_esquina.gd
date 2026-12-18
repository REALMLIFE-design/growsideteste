class_name BicicletarioDaEsquina
extends RefCounted

## Fatia 1399: o bicicletário de cano na esquina guardava a magrela da roda e a visita que trancava a bike ficava até a última história sem pressa do caminho e cada visita rendia prata

const PRECO_BICICLETARIO := 3046
const GORJETA_BICICLETARIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICICLETARIO)
	comprada = true

static func gorjeta_bicicletario() -> int:
	return GORJETA_BICICLETARIO if comprada else 0
