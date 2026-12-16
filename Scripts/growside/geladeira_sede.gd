extends RefCounted
class_name GeladeiraDaSede

## Fatia 633: a geladeira que conservava
## a torra no fundo, comprada
## por R$757: cada visita rende +R$11
## do copo que chega
## estalando.

const PRECO_GELADEIRA := 757
const GORJETA_GELADEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GELADEIRA):
		return false
	comprada = true
	return true

static func gorjeta_geladeira() -> int:
	if comprada:
		return GORJETA_GELADEIRA
	return 0
