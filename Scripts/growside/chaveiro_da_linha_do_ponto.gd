class_name ChaveiroDaLinhaDoPonto
extends RefCounted

## Fatia 3087: o chaveiro da linha do ponto de lata recortada balançava no cinto do cobrador com o número da linha e a visita que achou o chaveiro da linha devolveu antes da largada e cada visita rendia prata

const PRECO_CHAVEIROLINHA := 8110
const GORJETA_CHAVEIROLINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAVEIROLINHA)
	comprada = true

static func gorjeta_chaveirolinha() -> int:
	return GORJETA_CHAVEIROLINHA if comprada else 0
