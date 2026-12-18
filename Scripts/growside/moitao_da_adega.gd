class_name MoitaoDaAdega
extends RefCounted

## Fatia 2730: o moitão da adega descia a caixa do caminhão sem quebrar a garrafa nenhuma e a visita que segurava a ponta do moitão ganhava a dose do dia e cada visita rendia prata

const PRECO_MOITAO := 7039
const GORJETA_MOITAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOITAO)
	comprada = true

static func gorjeta_moitao() -> int:
	return GORJETA_MOITAO if comprada else 0
