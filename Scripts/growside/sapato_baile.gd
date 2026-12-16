extends RefCounted
class_name SapatoDoBaile

## Fatia 421: o sapato vernizado de fundo de armário, comprado no
## celular por R$250: com o pé bem calçado, cada venda aprovada no
## baile rende +R$11 de gorjeta da galera que elogia o sapatinho.

const PRECO_SAPATO := 250
const GORJETA_SAPATO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SAPATO):
		return false
	comprada = true
	return true

static func gorjeta_sapato() -> int:
	if comprada:
		return GORJETA_SAPATO
	return 0
