extends RefCounted
class_name CeraDaFaxina

## Fatia 349: a lata de cera de pisar brilhando que o Seu Valdo
## deixou no depósito, comprada no celular por R$230: o piso fica
## espelhado e cada faxina rende o gorjeta do brilho do piso.

const PRECO_CERA := 230
const GORJETA_POR_FAXINA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CERA):
		return false
	comprada = true
	return true

static func brilho_piso() -> int:
	if comprada:
		return GORJETA_POR_FAXINA
	return 0
