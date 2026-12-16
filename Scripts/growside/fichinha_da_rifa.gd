extends RefCounted
class_name FichinhaDaRifa

## Fatia 798: cada visita rende +R$11
## a fichinha numerada que a vizinhanca comprava fiado no caderno

const PRECO_FICHA := 1252
const GORJETA_FICHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FICHA):
		return false
	comprada = true
	return true

static func gorjeta_ficha() -> int:
	if comprada:
		return GORJETA_FICHA
	return 0
