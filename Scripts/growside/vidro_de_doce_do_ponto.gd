class_name VidroDeDoceDoPonto
extends RefCounted

## Fatia 1652: o vidro de doce do ponto guardava a bala e a pirulito do balcão e a visita que apontava o vidro de doce comprava a guloseima da saída da escola e cada visita rendia prata

const PRECO_vidrodoce := 3805
const GORJETA_vidrodoce := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vidrodoce)
	comprada = true

static func gorjeta_vidrodoce() -> int:
	return GORJETA_vidrodoce if comprada else 0
