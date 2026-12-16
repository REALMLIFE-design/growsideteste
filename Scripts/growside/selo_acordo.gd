extends RefCounted
class_name SeloDoAcordo

## Fatia 412: o selo de cera que fecha o contrato com a marca da
## coroa, comprado no celular por R$250: acordo lacrado rende a
## gorjeta do selo a cada contrato cumprido.

const PRECO_SELO := 250
const GORJETA_SELO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SELO):
		return false
	comprada = true
	return true

static func gorjeta_selo() -> int:
	if comprada:
		return GORJETA_SELO
	return 0
