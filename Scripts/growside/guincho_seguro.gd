extends RefCounted
class_name GuinchoDoSeguro

## Fatia 599: o guincho parceiro que chega
## em vinte minutos no meio da chuva,
## comprado por R$655: cada apolice
## rende +R$11 do cliente reboque
## sem sufoco.

const PRECO_GUINCHO := 655
const GORJETA_GUINCHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUINCHO):
		return false
	comprada = true
	return true

static func gorjeta_guincho() -> int:
	if comprada:
		return GORJETA_GUINCHO
	return 0
