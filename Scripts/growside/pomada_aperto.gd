extends RefCounted
class_name PomadaDoAperto

## Fatia 446: a pomada de mentol que refresca a mão antes do aperto,
## comprada no celular por R$226: aperto firme e gelado no chefe
## rende +R$10 de gorjeta da mão fria.

const PRECO_POMADA := 226
const GORJETA_POMADA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_POMADA):
		return false
	comprada = true
	return true

static func gorjeta_pomada() -> int:
	if comprada:
		return GORJETA_POMADA
	return 0
