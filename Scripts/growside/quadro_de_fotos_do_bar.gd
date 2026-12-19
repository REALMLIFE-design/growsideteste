class_name QuadroDeFotosDoBar
extends RefCounted

## Fatia 1538: o quadro de fotos do bar guardava as turmas de todas as décadas e a visita que se achava no quadro pedia a foto pra levar e cada visita rendia prata

const PRECO_quadrofotos := 3463
const GORJETA_quadrofotos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_quadrofotos)
	comprada = true

static func gorjeta_quadrofotos() -> int:
	return GORJETA_quadrofotos if comprada else 0
