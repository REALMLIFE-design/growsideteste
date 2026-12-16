extends RefCounted
class_name EtiquetaDoArmazem

## Fatia 430: a etiqueta adesiva de lote que o armazém distribui de
## graça pro caixa bonitinho, comprada no celular por R$240: cada
## lote vendido com etiqueta rende +R$12 de gorjeta do lote rotulado.

const PRECO_ETIQUETA := 240
const GORJETA_ETIQUETA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ETIQUETA):
		return false
	comprada = true
	return true

static func gorjeta_etiqueta() -> int:
	if comprada:
		return GORJETA_ETIQUETA
	return 0
