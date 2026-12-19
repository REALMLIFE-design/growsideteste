class_name LamparaDoPonto
extends RefCounted

## Fatia 3809: Lampara do Ponto, A lampara do ponto de venda iluminava a plataforma a noite..

const PRECO_LUZ := 9472
const GORJETA_LUZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUZ)
	comprada = true

static func gorjeta_luz() -> int:
	return GORJETA_LUZ if comprada else 0
