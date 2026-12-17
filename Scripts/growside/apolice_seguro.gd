extends RefCounted
class_name ApoliceDoSeguro

## Fatia 612: a apolice completa que cobre
## ate o vidro do retrovisor, comprada
## por R$694: cada apolice rende +R$11
## da tranqulidade de assinar
## sem ler as letras miudas.

const PRECO_APOLICE := 694
const GORJETA_APOLICE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_APOLICE):
		return false
	comprada = true
	return true

static func gorjeta_apolice() -> int:
	if comprada:
		return GORJETA_APOLICE
	return 0
