class_name BalcaoDeAtendimentoDoBar
extends RefCounted

## Fatia 3847: Balcao de Atendimento do Bar, O balcao de atendimento do bar organizava a fila da visita..

const PRECO_ATENDIMENTO := 9510
const GORJETA_ATENDIMENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ATENDIMENTO)
	comprada = true

static func gorjeta_atendimento() -> int:
	return GORJETA_ATENDIMENTO if comprada else 0
