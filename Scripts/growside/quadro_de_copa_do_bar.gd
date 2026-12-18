class_name QuadroDeCopaDoBar
extends RefCounted

## Fatia 2788: o quadro de copa do bar pendurava a foto da copa na parede de cedro e a visita que apontava o gol no quadro revia a jogada inteira com o dedo e cada visita rendia prata

const PRECO_QUADROCOPA := 7213
const GORJETA_QUADROCOPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADROCOPA)
	comprada = true

static func gorjeta_quadrocopa() -> int:
	return GORJETA_QUADROCOPA if comprada else 0
