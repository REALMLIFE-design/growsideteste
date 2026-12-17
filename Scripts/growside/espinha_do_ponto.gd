extends RefCounted
class_name EspinhaDoPonto

## Fatia 892: cada visita rende +R$11
## a espinha de peixe que o dono do ponto cuspia no chao pra marcar a vez

const PRECO_ESPINHA := 1534
const GORJETA_ESPINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPINHA):
		return false
	comprada = true
	return true

static func gorjeta_espinha() -> int:
	if comprada:
		return GORJETA_ESPINHA
	return 0
