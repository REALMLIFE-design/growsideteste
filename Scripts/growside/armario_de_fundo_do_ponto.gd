class_name ArmarioDeFundoDoPonto
extends RefCounted

## Fatia 2012: o armario de fundo do ponto guardou a louça da festa com o trinco que range de sempre e a visita que abriu o armario de fundo do ponto achou a xícara pintada da vovó e cada visita rendia prata

const PRECO_ARMARIOFUNDO := 4885
const GORJETA_ARMARIOFUNDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARMARIOFUNDO)
	comprada = true

static func gorjeta_armariofundo() -> int:
	return GORJETA_ARMARIOFUNDO if comprada else 0
