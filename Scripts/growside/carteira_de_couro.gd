extends RefCounted
class_name CarteiraDeCouro

## Fatia 327: a carteira de couro costurada a mão que o Nino pendura
## no cinto da esquina, comprada no celular por R$270: cada oferta
## aprovada rende a gorjeta do trocado organizado na carteira.

const PRECO_CARTEIRA := 270
const GORJETA_TROCADO := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTEIRA):
		return false
	comprada = true
	return true

static func gorjeta_trocado() -> int:
	if comprada:
		return GORJETA_TROCADO
	return 0
