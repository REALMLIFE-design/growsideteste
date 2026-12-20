extends RefCounted
class_name EsfregaoDaFaxina

## Fatia 362: o esfregão que a vó do Levi abençoou e ficou guardado
## atrás da porta, comprado no celular por R$240: a faxina sai
## brilhando e cada faxina rende a gorjeta do esfregão.

const PRECO_ESFREGAO := 240
const GORJETA_POR_FAXINA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESFREGAO):
		return false
	comprada = true
	return true

static func brilho_fundo() -> int:
	if comprada:
		return GORJETA_POR_FAXINA
	return 0
