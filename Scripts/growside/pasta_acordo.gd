extends RefCounted
class_name PastaDoAcordo

## Fatia 388: a pasta de couro preta que fecha o acordo em cima da
## mesa do Chefão, comprada no celular por R$250: contrato assinado
## com pasta dura tem peso de papel e rende a gorjeta do acordo.

const PRECO_PASTA := 250
const GORJETA_ACORDO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PASTA):
		return false
	comprada = true
	return true

static func peso_do_papel() -> int:
	if comprada:
		return GORJETA_ACORDO
	return 0
