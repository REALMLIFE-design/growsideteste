class_name QuadroDeAvisosDoPonto
extends RefCounted

## Fatia 2072: o quadro de avisos do ponto pregou o recado da feira com o papel enrolado de sempre e a visita que leu o quadro de avisos do ponto e cada visita rendia prata

const PRECO_QUADAVISOS := 5065
const GORJETA_QUADAVISOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADAVISOS)
	comprada = true

static func gorjeta_quadavisos() -> int:
	return GORJETA_QUADAVISOS if comprada else 0
