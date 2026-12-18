class_name QuadroDeRecadosDoBar
extends RefCounted

## Fatia 1603: o quadro de recados do bar guardava o bilhete do fregues que devia a dose de ontem e a visita que lia o quadro ria do recado antigo e cada visita rendia prata

const PRECO_quadro := 3658
const GORJETA_quadro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_quadro)
	comprada = true

static func gorjeta_quadro() -> int:
	return GORJETA_quadro if comprada else 0
