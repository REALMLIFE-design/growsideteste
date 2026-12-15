extends RefCounted
class_name SobremesaDaVo

## Fatia 130: a sobremesa que a vo manda junto, comprada na Loja por
## R$320: a entrega na casa da Dona Sol leva 5 de brisa por visita em
## vez de 3 — cortesia abre porta, e porta aberta leva pacote maior.

const PRECO_SOBREMESA := 320
const MAX_COM_SOBREMESA := 5
const MAX_PADRAO := 3

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SOBREMESA):
		return false
	comprada = true
	return true

static func max_por_visita() -> int:
	if comprada:
		return MAX_COM_SOBREMESA
	return MAX_PADRAO
