extends RefCounted
class_name GoiabinhaDoPonto

## Fatia 853: cada visita rende +R$11
## a goiabinha que o dono do ponto oferecia a quem esperava a vez sentado no muro

const PRECO_GOIABINHA := 1417
const GORJETA_GOIABINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GOIABINHA):
		return false
	comprada = true
	return true

static func gorjeta_goiabinha() -> int:
	if comprada:
		return GORJETA_GOIABINHA
	return 0
