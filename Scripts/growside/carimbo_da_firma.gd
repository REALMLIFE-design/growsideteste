extends RefCounted
class_name CarimboDaFirma

## Fatia 499: o carimbo de borracha com a firma do Nino,
## comprado por R$355: cada contrato fechado com a marca
## roxa no papel rende +R$11 da confiança do freguês que
## sai da mesa achando que fechou negócio com empresa.

const PRECO_CARIMBO := 355
const GORJETA_CARIMBO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CARIMBO):
		return false
	comprado = true
	return true

static func gorjeta_carimbo() -> int:
	if comprado:
		return GORJETA_CARIMBO
	return 0
