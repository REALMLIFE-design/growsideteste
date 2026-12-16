extends RefCounted
class_name BebedouroDaSede

## Fatia 594: o bebedouro de galão azul que
## solta a bolha de ar, comprado por R$640:
## cada visita rende +R$11 do fregues
## que esperou a fila do copo gelado.

const PRECO_BEBEDOURO := 640
const GORJETA_BEBEDOURO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BEBEDOURO):
		return false
	comprada = true
	return true

static func gorjeta_bebedouro() -> int:
	if comprada:
		return GORJETA_BEBEDOURO
	return 0
