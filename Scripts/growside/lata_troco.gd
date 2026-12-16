extends RefCounted
class_name LataDoTroco

## Fatia 439: a lata de leite condensado que organiza o troco no saque,
## comprada no celular por R$218: com a nota contada na latinha, cada
## saque do cofre rende +R$8 de gorjeta do troco certinho.

const PRECO_LATA := 218
const GORJETA_LATA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LATA):
		return false
	comprada = true
	return true

static func gorjeta_lata() -> int:
	if comprada:
		return GORJETA_LATA
	return 0
