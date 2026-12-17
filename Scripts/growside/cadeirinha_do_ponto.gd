extends RefCounted
class_name CadeirinhaDoPonto

## Fatia 827: cada visita rende +R$11
## a cadeirinha de plastico que a dona punha pra quem esperava no ponto

const PRECO_CADEIRINHA := 1339
const GORJETA_CADEIRINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CADEIRINHA):
		return false
	comprada = true
	return true

static func gorjeta_cadeirinha() -> int:
	if comprada:
		return GORJETA_CADEIRINHA
	return 0
