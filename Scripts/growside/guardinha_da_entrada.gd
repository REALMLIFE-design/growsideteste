extends RefCounted
class_name GuardinhaDaEntrada

## Fatia 847: cada visita rende +R$11
## o guardinha de chaveiros que vigiava a porta da seguradora enquanto a apolice era digitada

const PRECO_GUARDINHA := 1399
const GORJETA_GUARDINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARDINHA):
		return false
	comprada = true
	return true

static func gorjeta_guardinha() -> int:
	if comprada:
		return GORJETA_GUARDINHA
	return 0
