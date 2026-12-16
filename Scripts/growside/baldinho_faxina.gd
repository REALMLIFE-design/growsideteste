extends RefCounted
class_name BaldinhoDaFaxina

## Fatia 422: o baldinho de plástico com roda que a vó guardou no
## fundo do tanque, comprado no celular por R$225: cada faxina
## aprovada rende +R$10 de gorjeta do serviço completo no baldinho.

const PRECO_BALDINHO := 225
const GORJETA_BALDINHO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALDINHO):
		return false
	comprada = true
	return true

static func gorjeta_baldinho() -> int:
	if comprada:
		return GORJETA_BALDINHO
	return 0
