extends RefCounted
class_name VentiladorDaAdega

## Fatia 306: o ventilador de geladeira que o Nino pregou na
## isopor da adega, comprado no celular por R$230: cada gelada
## vendida sai geladissima e rende +R$7 de gorjeta extra.

const PRECO_VENTILADOR := 230
const GORJETA_POR_GELADA := 7

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VENTILADOR):
		return false
	comprada = true
	return true

static func gorjeta_gelada() -> int:
	if comprada:
		return GORJETA_POR_GELADA
	return 0
