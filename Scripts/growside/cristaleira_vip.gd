extends RefCounted
class_name CristaleiraDoVip

## Fatia 718: cada visita rende +R$11
## a cristaleira que guardava os trofeus do camarote

const PRECO_CRISTALEIRA := 1012
const GORJETA_CRISTALEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CRISTALEIRA):
		return false
	comprada = true
	return true

static func gorjeta_cristaleira() -> int:
	if comprada:
		return GORJETA_CRISTALEIRA
	return 0
