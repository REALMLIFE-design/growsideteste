class_name LampiãoDoQuintal
extends RefCounted

## Fatia 1656: o lampião do quintal iluminava a mesa da janta no fundo do terreno e a visita que sentava no brilho do lampião ficava até o querosente acabar e cada visita rendia prata

const PRECO_lampiao := 3817
const GORJETA_lampiao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lampiao)
	comprada = true

static func gorjeta_lampiao() -> int:
	return GORJETA_lampiao if comprada else 0
