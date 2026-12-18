class_name FitaMetricaDoPonto
extends RefCounted

## Fatia 2132: a fita métrica do ponto media a distância da banca até o poste e cada visita rendia prata

const PRECO_FITAMETRICA := 5245
const GORJETA_FITAMETRICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FITAMETRICA)
	comprada = true

static func gorjeta_fitametrica() -> int:
	return GORJETA_FITAMETRICA if comprada else 0
