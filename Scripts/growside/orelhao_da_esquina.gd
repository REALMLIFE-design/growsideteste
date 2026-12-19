class_name OrelhaoDaEsquina
extends RefCounted

## Fatia 1324: o orelhão azul na esquina era a linha direta da vila e a visita que ligava prã mãe contava que tava tudo bem e voltava sorrindo e cada visita rendia prata

const PRECO_ORELHAO := 2821
const GORJETA_ORELHAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ORELHAO)
	comprada = true

static func gorjeta_orelhao() -> int:
	return GORJETA_ORELHAO if comprada else 0
