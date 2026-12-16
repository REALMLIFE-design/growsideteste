extends RefCounted
class_name ExtintorDoSeguro

## Fatia 703: cada visita rende +R$11
## o extintor que apagava o susto antes de virar história

const PRECO_EXTINTOR := 967
const GORJETA_EXTINTOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_EXTINTOR):
		return false
	comprada = true
	return true

static func gorjeta_extintor() -> int:
	if comprada:
		return GORJETA_EXTINTOR
	return 0
