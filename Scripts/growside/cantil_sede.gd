extends RefCounted
class_name CantilDaSede

## Fatia 607: o cantil de aco que guarda
## agua fresca pro brazo da tarde, comprado
## por R$679: cada visita rende +R$11
## do gole que salva
## o servico parado.

const PRECO_CANTIL := 679
const GORJETA_CANTIL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANTIL):
		return false
	comprada = true
	return true

static func gorjeta_cantil() -> int:
	if comprada:
		return GORJETA_CANTIL
	return 0
