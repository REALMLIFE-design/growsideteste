extends RefCounted
class_name CeraDoCapô

## Fatia 435: a cera de carnaúba que o manobrista esqueceu no tanque,
## comprada no celular por R$245: passando a cera no capô, cada
## lavagem rende +R$11 de gorjeta do carro espelhando na saída.

const PRECO_CERA := 245
const GORJETA_CERA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CERA):
		return false
	comprada = true
	return true

static func gorjeta_cera() -> int:
	if comprada:
		return GORJETA_CERA
	return 0
