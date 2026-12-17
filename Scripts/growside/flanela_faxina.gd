extends RefCounted
class_name FlanelaDaFaxina

## Fatia 371: a flanela macia da vó que deixa o espelho da sala
## brilhando, comprada no celular por R$240: faxina que termina com
## espelho limpo rende a gorjeta do espelho polido.

const PRECO_FLANELA := 240
const GORJETA_ESPELHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FLANELA):
		return false
	comprada = true
	return true

static func espelho_polido() -> int:
	if comprada:
		return GORJETA_ESPELHO
	return 0
