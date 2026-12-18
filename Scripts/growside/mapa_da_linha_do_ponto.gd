class_name MapaDaLinhaDoPonto
extends RefCounted

## Fatia 2937: o mapa da linha do ponto desenhado a caneta na aba do cobrador mostrava o desvio da obra e a visita que estudou o mapa da linha chegou na feira sem erro e cada visita rendia prata

const PRECO_MAPALINHA := 7660
const GORJETA_MAPALINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MAPALINHA)
	comprada = true

static func gorjeta_mapalinha() -> int:
	return GORJETA_MAPALINHA if comprada else 0
