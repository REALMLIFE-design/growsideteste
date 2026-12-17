extends RefCounted
class_name ChineloDaPlaca

## Fatia 463: o chinelo de borracha que o menino usa pra
## correr atrás das placas de brisa, comprado por R$251:
## cada placa encontrada rende +R$11 da pisada firme.

const PRECO_CHINELO := 251
const PISADA_CHINELO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHINELO):
		return false
	comprada = true
	return true

static func pisada_chinelo() -> int:
	if comprada:
		return PISADA_CHINELO
	return 0
